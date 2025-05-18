const app = require('./app');
const port = 3000;

app.get('/',(req,res)=>{res.send("Hello NOde")});

app.listen(port,()=>{
console.log('Server listening on Port http://localhost:${port}');
});