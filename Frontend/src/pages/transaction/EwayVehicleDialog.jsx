import { useEffect, useMemo, useState } from 'react';
import {
  Alert, Box, Button, Checkbox, CircularProgress, Dialog, DialogActions, DialogContent, DialogTitle, MenuItem, TextField, Typography,
} from '@mui/material';
import { FileDownload } from '@mui/icons-material';
import api, { errorMessage } from '../../api';

// E-way bill vehicle update (Part-B) as a JSON file for the e-way bill portal's bulk upload.
// The user ticks branches / customers of the sheet whose bills have an e-way bill number. The file has one
// userGstin, so bills of branches with different GST numbers go into separate files.

const REASONS = [
  { code: 1, label: 'Due to break down' },
  { code: 2, label: 'Due to transhipment' },
  { code: 3, label: 'Others' },
  { code: 4, label: 'First time' },
];
const TRANS_ROAD = 1;
const money = (v) => Number(v || 0).toLocaleString('en-IN', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
const ddmmyyyy = (iso) => iso.split('-').reverse().join('/');
const todayIso = () => {
  const d = new Date();
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
};
const custKey = (b) => `${b.company_code}|${b.ba_code}|${b.cu_code}`;
const cleanVehicle = (v) => String(v || '').toUpperCase().replace(/[^A-Z0-9]/g, '');

function download(name, data) {
  const url = URL.createObjectURL(new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' }));
  const a = document.createElement('a');
  a.href = url;
  a.download = name;
  a.click();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}

export default function EwayVehicleDialog({ sheet, onClose }) {
  const [data, setData] = useState(null);
  const [error, setError] = useState('');
  const [picked, setPicked] = useState(new Set()); // customer keys
  const [form, setForm] = useState({ vehicleNo: '', reason: 3, remark: '', docNo: '', docDate: todayIso() });

  useEffect(() => {
    if (!sheet) return;
    setData(null);
    setError('');
    api.get(`/trip-sheets/${sheet.code}/eway-bills`)
      .then(({ data: d }) => {
        setData(d);
        setPicked(new Set(d.bills.map(custKey)));
        setForm({
          vehicleNo: cleanVehicle(d.sheet.vehicle_number), reason: 3, remark: `Trip sheet ${d.sheet.tsc_no}`,
          docNo: d.sheet.tsc_no, docDate: todayIso(),
        });
      })
      .catch((err) => setError(errorMessage(err)));
  }, [sheet]);

  // branch > customer > bills
  const branches = useMemo(() => {
    const map = new Map();
    (data?.bills || []).forEach((b) => {
      const bk = `${b.company_code}|${b.ba_code}`;
      if (!map.has(bk)) map.set(bk, { key: bk, name: b.company_branch, gst: b.gst_number, place: b.branch_place, state: b.state_code, customers: new Map() });
      const br = map.get(bk);
      const ck = custKey(b);
      if (!br.customers.has(ck)) br.customers.set(ck, { key: ck, name: b.cuc_desc, place: b.cuc_place, bills: [] });
      br.customers.get(ck).bills.push(b);
    });
    return [...map.values()].map((br) => ({ ...br, customers: [...br.customers.values()] }));
  }, [data]);

  const toggle = (keys, on) => setPicked((p) => {
    const n = new Set(p);
    keys.forEach((k) => (on ? n.add(k) : n.delete(k)));
    return n;
  });
  const chosen = (data?.bills || []).filter((b) => picked.has(custKey(b)));
  const allKeys = branches.flatMap((br) => br.customers.map((c) => c.key));
  const missingBranch = [...new Set(chosen.filter((b) => !b.gst_number || !b.branch_place || !b.state_code).map((b) => b.company_branch))];
  const vehicle = cleanVehicle(form.vehicleNo);
  const vehicleOk = /^[A-Z0-9]{6,15}$/.test(vehicle);
  const problem = !chosen.length ? 'Tick the customers whose e-way bills get the vehicle'
    : !vehicleOk ? 'Enter the vehicle number (letters and digits, e.g. KL07AB1234)'
      : form.reason === 3 && !form.remark.trim() ? 'Enter a remark for reason Others'
        : missingBranch.length ? `No GST number, place or state code for ${missingBranch.join(', ')} (run the branch sync)`
          : null;

  const generate = () => {
    const byGstin = new Map();
    chosen.forEach((b) => {
      if (!byGstin.has(b.gst_number)) byGstin.set(b.gst_number, []);
      byGstin.get(b.gst_number).push(b);
    });
    byGstin.forEach((bills, gstin) => {
      download(`ewb-vehicle-${data.sheet.tsc_no}${byGstin.size > 1 ? `-${gstin}` : ''}.json`, {
        version: '1.0.0123',
        userGstin: gstin,
        vehicleUpdts: bills.map((b) => ({
          ewbno: Number(b.eway_billno),
          transMode: TRANS_ROAD,
          vehicleType: 'R',
          vehicleNo: vehicle,
          docNo: form.docNo.trim().slice(0, 15),
          docDate: form.docDate ? ddmmyyyy(form.docDate) : '',
          fromPlace: b.branch_place.slice(0, 50),
          fromState: Number(b.state_code),
          reason: form.reason,
          remark: form.remark.trim().slice(0, 50),
        })),
      });
    });
  };

  const fieldSx = { '& .MuiInputBase-input': { fontSize: 14 } };
  const tick = (keys) => {
    const n = keys.filter((k) => picked.has(k)).length;
    return { checked: n > 0 && n === keys.length, indeterminate: n > 0 && n < keys.length };
  };

  return (
    <Dialog open={Boolean(sheet)} onClose={onClose} maxWidth="md" fullWidth>
      <DialogTitle sx={{ pb: 1 }}>
        E-way bill vehicle update (JSON)
        {data && (
          <Typography variant="body2" color="text.secondary">
            {data.sheet.tsc_no} · {data.bills.length} of {data.total_bills} bills have an e-way bill number
          </Typography>
        )}
      </DialogTitle>
      <DialogContent dividers>
        {error && <Alert severity="error">{error}</Alert>}
        {!data && !error && <Box sx={{ textAlign: 'center', py: 4 }}><CircularProgress /></Box>}
        {data && !data.bills.length && <Alert severity="info">No bill on this trip sheet has an e-way bill number.</Alert>}
        {data && data.bills.length > 0 && (
          <>
            <Box sx={{ display: 'grid', gridTemplateColumns: 'repeat(12, 1fr)', gap: 1.5, mb: 2 }}>
              <TextField
                size="small" label="Vehicle number" required value={form.vehicleNo} sx={{ ...fieldSx, gridColumn: 'span 4' }}
                onChange={(e) => setForm({ ...form, vehicleNo: e.target.value.toUpperCase() })}
                helperText={data.sheet.vehicle_number ? 'From the trip sheet' : 'The trip sheet has no vehicle'}
              />
              <TextField
                select size="small" label="Reason" value={form.reason} sx={{ ...fieldSx, gridColumn: 'span 4' }}
                onChange={(e) => setForm({ ...form, reason: Number(e.target.value) })}
              >
                {REASONS.map((r) => <MenuItem key={r.code} value={r.code}>{r.code} - {r.label}</MenuItem>)}
              </TextField>
              <TextField
                size="small" label="Remark" value={form.remark} inputProps={{ maxLength: 50 }} sx={{ ...fieldSx, gridColumn: 'span 4' }}
                onChange={(e) => setForm({ ...form, remark: e.target.value })}
              />
              <TextField
                size="small" label="Transport doc no" value={form.docNo} inputProps={{ maxLength: 15 }} sx={{ ...fieldSx, gridColumn: 'span 4' }}
                onChange={(e) => setForm({ ...form, docNo: e.target.value })}
              />
              <TextField
                size="small" type="date" label="Transport doc date" value={form.docDate} InputLabelProps={{ shrink: true }}
                sx={{ ...fieldSx, gridColumn: 'span 4' }} onChange={(e) => setForm({ ...form, docDate: e.target.value })}
              />
              <Typography variant="caption" color="text.secondary" sx={{ gridColumn: 'span 4', alignSelf: 'center' }}>
                Mode: Road · Vehicle type: Regular. From place and state: the bill&apos;s branch.
              </Typography>
            </Box>

            <Box sx={{ display: 'flex', alignItems: 'center', borderBottom: '1px solid #d5d8e0', pb: 0.5, mb: 0.5 }}>
              <Checkbox size="small" {...tick(allKeys)} onChange={(e) => toggle(allKeys, e.target.checked)} />
              <Typography sx={{ fontWeight: 700, fontSize: 14 }}>Branches and customers</Typography>
              <Typography sx={{ ml: 'auto', fontSize: 13, color: '#555' }}>{chosen.length} e-way bill{chosen.length === 1 ? '' : 's'} ticked</Typography>
            </Box>
            {branches.map((br) => {
              const keys = br.customers.map((c) => c.key);
              return (
                <Box key={br.key} sx={{ mb: 1 }}>
                  <Box sx={{ display: 'flex', alignItems: 'center', bgcolor: '#e8eefb', borderRadius: 1 }}>
                    <Checkbox size="small" {...tick(keys)} onChange={(e) => toggle(keys, e.target.checked)} />
                    <Typography sx={{ fontWeight: 700, fontSize: 14 }}>{br.name}</Typography>
                    <Typography sx={{ ml: 'auto', mr: 1.5, fontSize: 12, color: br.gst ? '#555' : '#d32f2f' }}>
                      {br.gst ? `GSTIN ${br.gst} · ${br.place || '?'} · state ${br.state || '?'}` : 'No GST number for this branch'}
                    </Typography>
                  </Box>
                  {br.customers.map((c) => (
                    <Box key={c.key} sx={{ display: 'flex', alignItems: 'flex-start', pl: 3 }}>
                      <Checkbox size="small" checked={picked.has(c.key)} onChange={(e) => toggle([c.key], e.target.checked)} />
                      <Box sx={{ pt: 0.9, flex: 1 }}>
                        <Typography sx={{ fontSize: 14, fontWeight: 600 }}>
                          {c.name}{c.place && <Box component="span" sx={{ fontWeight: 400, color: '#777' }}> · {c.place}</Box>}
                        </Typography>
                        {c.bills.map((b) => (
                          <Typography key={b.sm_slno} sx={{ fontSize: 13, color: '#444' }}>
                            Bill {b.smc_no} · E-way <b>{b.eway_billno}</b> · ₹ {money(b.net_amount)}
                          </Typography>
                        ))}
                      </Box>
                    </Box>
                  ))}
                </Box>
              );
            })}
          </>
        )}
      </DialogContent>
      <DialogActions>
        {data && data.bills.length > 0 && problem && (
          <Typography sx={{ mr: 'auto', ml: 1, fontSize: 13, color: '#b3261e' }}>{problem}</Typography>
        )}
        <Button onClick={onClose}>Close</Button>
        <Button variant="contained" startIcon={<FileDownload />} disabled={!data || Boolean(problem)} onClick={generate}>
          Generate JSON
        </Button>
      </DialogActions>
    </Dialog>
  );
}
