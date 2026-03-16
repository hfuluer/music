const fs = require('fs');
const content = fs.readFileSync('c:/Users/MSİ/antigravity uygulama geliştirme/turk-musikisi-ritim/index.html', 'utf8');

const styleMatch = content.match(/<style>([\s\S]*?)<\/style>/);
if (!styleMatch) {
    console.log("No style tag found.");
    process.exit(1);
}

const css = styleMatch[1];
const lines = css.split('\n');
let depth = 0;
let lastOpenLine = -1;

for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    for (let c of line) {
        if (c === '{') {
            depth++;
            lastOpenLine = i;
        } else if (c === '}') {
            depth--;
            if (depth < 0) {
                console.log(`Extra closing brace at CSS line ${i + 1}`);
            }
        }
    }
}

console.log(`Final depth: ${depth}. Last open brace was around CSS line ${lastOpenLine + 1}`);
