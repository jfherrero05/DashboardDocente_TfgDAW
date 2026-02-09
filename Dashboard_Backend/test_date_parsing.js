const fs = require('fs');

const dateStr = '2026-02-09 09:00:00';
const d = new Date(dateStr);
const output = {
    input: dateStr,
    parsed: d.toString(),
    iso: d.toISOString ? d.toISOString() : 'error',
    isValid: !isNaN(d.getTime())
};

console.log(JSON.stringify(output, null, 2));
fs.writeFileSync('date_test.json', JSON.stringify(output, null, 2));
