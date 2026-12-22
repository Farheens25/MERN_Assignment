let count=0;

let counter=document.getElementById("count");
let increment=document.getElementById("increment");
let decrement=document.getElementById("decrement");
let reset=document.getElementById("reset");

let positive=document.getElementById("positive");
let negative=document.getElementById("negative");
let zero=document.getElementById("zero");

function updateCounter(){
  counter.innerText=count;
  if (count>0){
    counter.style.color="green";
  }
  else if(count<0){
    counter.style.color="red";
  }
  else{
    counter.style.color="black";
  }


positive.innerText = count > 0 ? count : 0;
negative.innerText = count < 0 ? count : 0;
zero.innerText = count ===0 ? count: 0;
}
 
  increment.addEventListener("click",function(){
    count++;
    updateCounter();
});

decrement.addEventListener("click",function(){
  count--;
  updateCounter();
});

reset.addEventListener("click",function(){
  count=0;
  updateCounter();

});
