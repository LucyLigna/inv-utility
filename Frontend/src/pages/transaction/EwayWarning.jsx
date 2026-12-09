import { Tooltip } from '@mui/material';
import { WarningAmber } from '@mui/icons-material';

// A customer's bills on a trip sheet worth more than this need e-way bills
export const EWAY_LIMIT = 50000;
const money = (v) => Number(v || 0).toLocaleString('en-IN', { minimumFractionDigits: 2, maximumFractionDigits: 2 });

// Warning before a customer's total on a trip sheet (Trip Sheet - Bill Details, the Customers pop-up on Trip Sheet):
// over EWAY_LIMIT with a bill that has no e-way bill number. Red when none of the bills has one, amber when only
// some lack it; the tip lists them. group: { amount, bills } from sheetGroups' byCustomer
export default function EwayWarning({ group }) {
  const missing = group.bills.filter((b) => !b.eway_billno);
  if (group.amount <= EWAY_LIMIT || !missing.length) return null;
  const none = missing.length === group.bills.length;
  const list = missing.slice(0, 8).map((b) => b.smc_no).join(', ') + (missing.length > 8 ? '…' : '');
  return (
    <Tooltip
      title={`Total ₹ ${money(group.amount)} is over ₹ ${money(EWAY_LIMIT)}: ${none
        ? "none of this customer's bills has an e-way bill number"
        : `${missing.length} of ${group.bills.length} bills have no e-way bill number`} (${list})`}
    >
      <WarningAmber
        fontSize="small" aria-label="e-way bill number missing"
        sx={{ color: none ? '#d32f2f' : '#ed8c00', verticalAlign: 'middle', mr: 0.5 }}
      />
    </Tooltip>
  );
}
