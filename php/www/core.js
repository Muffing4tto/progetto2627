var toggle = true
function togglePsw() {
    var field = document.getElementById("pwd");
    field.type= toggle?"text":"password";
    toggle=!toggle
}