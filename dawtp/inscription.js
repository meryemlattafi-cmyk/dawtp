function Validation_infos(){

var nom = document.getElementById("nom").value.trim();
var prenom = document.getElementById("prenom").value.trim();
var age = parseInt(document.getElementById("age").value);
var phone = document.getElementById("phone").value.trim();
var address = document.getElementById("address").value.trim();
var password = document.getElementById("password").value;
var confirm = document.getElementById("confirm").value;

if(nom=="" || prenom=="" || address=="" || phone=="" || password=="" || confirm==""){
  alert("Fill all fields");
  return false;
}

if(age<17 || age>100){
  alert("Invalid age");
  return false;
}

if(!/^\d{9,}$/.test(phone)){
  alert("Invalid phone number");
  return false;
}

if(password.length<8){
  alert("Password too short");
  return false;
}

if(password!=confirm){
  alert("Passwords do not match");
  return false;
}

alert("Account created successfully");
return true;

}