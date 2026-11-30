document.querySelectorAll('[data-role]').forEach((button)=>{
  button.addEventListener('click',()=>{
    const role=button.dataset.role;
    const status=document.getElementById('status-text');
    status.textContent=role+' প্রবেশপথ নির্বাচন করা হয়েছে। নিরাপদ লগইন এখনো সংযুক্ত হয়নি; বাস্তব Auth তৈরি ও পরীক্ষা না হওয়া পর্যন্ত কোনো লগইন সফল দেখানো হবে না।';
    document.querySelectorAll('[data-role]').forEach((item)=>item.setAttribute('aria-pressed',String(item===button)));
  });
});
