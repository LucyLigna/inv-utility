import { useCallback, useEffect, useState } from 'react';
import {
  Alert, Box, Button, CircularProgress, Dialog, DialogActions, DialogContent, DialogTitle, Table, TableBody, TableCell,
  TableHead, TableRow, Typography,
} from '@mui/material';
import { LockOpenOutlined, LockOutlined } from '@mui/icons-material';
import api, { errorMessage } from '../../api';

// Branch wise close of a trip sheet: the branches its route serves (and any with bills on it). A closed branch can
// no longer mark bills to this sheet, or take bills off it, in Branch Wise Bill Marking. Reopen undoes it.
const BORDER = '1px solid #d5d8e0';
const cell = { border: BORDER, px: 1.25, py: 0.5, fontSize: 14 };
const head = { ...cell, fontWeight: 700, bgcolor: '#f5f6fa' };
const showDateTime = (v) => (v ? `${v.slice(0, 10).split('-').reverse().join('-')} ${v.slice(11)}` : '');

export default function BranchCloseDialog({ sheet, onClose }) {
  const [data, setData] = useState(null);
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(null); // branch key being changed
  const [changed, setChanged] = useState(false);

  const load = useCallback(() => {
    if (!sheet) return;
    api.get(`/trip-sheets/${sheet.code}/branches`)
      .then(({ data: d }) => setData(d))
      .catch((err) => setError(errorMessage(err)));
  }, [sheet]);

  useEffect(() => {
    setData(null);
    setError('');
    setChanged(false);
    load();
  }, [load]);

  const setClosed = async (b, close) => {
    const key = `${b.company_code}~${b.ba_code}`;
    setBusy(key);
    setError('');
    try {
      await api.post(`/trip-sheets/${sheet.code}/branches/${encodeURIComponent(key)}/${close ? 'close' : 'reopen'}`);
      setChanged(true);
      load();
    } catch (err) {
      setError(errorMessage(err));
    } finally {
      setBusy(null);
    }
  };

  const active = data?.sheet.status === 'Active';
  return (
    <Dialog open={Boolean(sheet)} onClose={() => onClose(changed)} maxWidth="md" fullWidth>
      <DialogTitle sx={{ pb: 1 }}>
        Branch close
        {sheet && (
          <Typography variant="body2" color="text.secondary">
            {sheet.tsc_no} · {sheet.route_name}
          </Typography>
        )}
      </DialogTitle>
      <DialogContent dividers>
        {error && <Alert severity="error" sx={{ mb: 1.5 }}>{error}</Alert>}
        {!data && !error && <Box sx={{ textAlign: 'center', py: 4 }}><CircularProgress /></Box>}
        {data && !active && (
          <Alert severity="info" sx={{ mb: 1.5 }}>This trip sheet is {data.sheet.status.toLowerCase()}; branches can be closed only on an active sheet.</Alert>
        )}
        {data && !data.branches.length && <Typography variant="body2" color="text.secondary">The route serves no branch.</Typography>}
        {data && data.branches.length > 0 && (
          <Table size="small" sx={{ borderCollapse: 'collapse' }}>
            <TableHead>
              <TableRow>
                <TableCell sx={head}>Branch</TableCell>
                <TableCell sx={{ ...head, textAlign: 'right' }}>Bills</TableCell>
                <TableCell sx={{ ...head, textAlign: 'right' }}>Cases</TableCell>
                <TableCell sx={head}>Status</TableCell>
                <TableCell sx={{ ...head, width: 120 }} />
              </TableRow>
            </TableHead>
            <TableBody>
              {data.branches.map((b) => {
                const key = `${b.company_code}~${b.ba_code}`;
                const closed = Boolean(b.closed_at);
                return (
                  <TableRow key={key} sx={closed ? { bgcolor: '#fafafa' } : undefined}>
                    <TableCell sx={{ ...cell, fontWeight: 600 }}>
                      {b.company_branch}
                      {b.company_branch_code && <Box sx={{ fontWeight: 400, fontSize: 12, color: '#777' }}>{b.company_branch_code}</Box>}
                    </TableCell>
                    <TableCell sx={{ ...cell, textAlign: 'right' }}>{b.bills}</TableCell>
                    <TableCell sx={{ ...cell, textAlign: 'right' }}>{b.cases}</TableCell>
                    <TableCell sx={cell}>
                      {closed ? (
                        <Box sx={{ display: 'flex', alignItems: 'center', gap: 0.5, color: '#c77700' }}>
                          <LockOutlined sx={{ fontSize: 16 }} />
                          Closed {showDateTime(b.closed_at)}{b.closed_by ? ` by ${b.closed_by}` : ''}
                        </Box>
                      ) : <Box sx={{ color: '#2e7d32' }}>Open</Box>}
                    </TableCell>
                    <TableCell sx={{ ...cell, textAlign: 'center' }}>
                      <Button
                        size="small" variant={closed ? 'text' : 'outlined'} color={closed ? 'primary' : 'warning'}
                        startIcon={closed ? <LockOpenOutlined /> : <LockOutlined />}
                        disabled={!active || Boolean(busy)} onClick={() => setClosed(b, !closed)}
                      >
                        {busy === key ? '…' : closed ? 'Reopen' : 'Close'}
                      </Button>
                    </TableCell>
                  </TableRow>
                );
              })}
            </TableBody>
          </Table>
        )}
        <Typography variant="caption" color="text.secondary" sx={{ display: 'block', mt: 1 }}>
          A closed branch can&apos;t put bills on this trip sheet, or take them off, in Branch Wise Bill Marking.
        </Typography>
      </DialogContent>
      <DialogActions>
        <Button onClick={() => onClose(changed)}>Close</Button>
      </DialogActions>
    </Dialog>
  );
}
