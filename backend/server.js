const express = require('express');
const path = require('path'); 
const app = express();
const port = 3000;

const items = require('../data/data.js');


app.use('/assets', express.static(path.join(__dirname,'..', 'assets')));

app.use('/css', express.static(path.join(__dirname, '..', 'css')));

app.use('/backend', express.static(path.join(__dirname)));

app.get('/api/topics', (req, res) => {
    res.json(items);
});


let currentIndex = 0;

app.get('/api/item', (req, res) => {
    res.json({ item: items[currentIndex] });
});

app.get('/api/item/next', (req, res) => {
    currentIndex = (currentIndex + 1) % items.length;
    res.json({ item: items[currentIndex] });
});

app.get('/api/item/prev', (req, res) => {
    currentIndex = (currentIndex - 1 + items.length) % items.length;
    res.json({ item: items[currentIndex] });
});


app.get('/api/item/:id', (req, res) => {
    const id = req.params.id;
    const found = items.find(x => String(x.id) === String(id));
    if (!found) return res.status(404).json({ error: 'Not found' });
    res.json({ item: found });
});

app.get('/item*', (req, res) => {
    res.sendFile(path.join(__dirname, '..', 'index.html'));
});

app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, '..', 'index.html'));
});


app.listen(port, () => {
    console.log(`Server running on http://localhost:${port}`);
});