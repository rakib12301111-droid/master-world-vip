const APP_VERSION = "0.2.0";
const UPDATE_MANIFEST_URL = "https://raw.githubusercontent.com/rakib12301111-droid/master-world-vip/new-master-world-vip-app/new-app/version.json";
let availableVersion = null;

document.querySelectorAll('[data-role]').forEach((button)=>{
  button.addEventListener('click',()=>{
    const role=button.dataset.role;
    const status=document.getElementById('status-text');
    status.textContent=role+' প্রবেশপথ নির্বাচন করা হয়েছে। নিরাপদ লগইন এখনো সংযুক্ত হয়নি; বাস্তব Auth তৈরি ও পরীক্ষা না হওয়া পর্যন্ত কোনো লগইন সফল দেখানো হবে না।';
    document.querySelectorAll('[data-role]').forEach((item)=>item.setAttribute('aria-pressed',String(item===button)));
  });
});

function compareVersions(a,b){
  const left=String(a).split('.').map(Number);
  const right=String(b).split('.').map(Number);
  for(let i=0;i<Math.max(left.length,right.length);i++){
    const x=left[i]||0, y=right[i]||0;
    if(x>y)return 1;
    if(x<y)return -1;
  }
  return 0;
}

async function checkForUpdates(){
  const status=document.getElementById('update-status');
  const applyButton=document.getElementById('apply-update');
  const versionLabel=document.getElementById('app-version');
  if(!status || !applyButton)return;
  status.textContent='সর্বশেষ সংস্করণ খোঁজা হচ্ছে…';
  applyButton.hidden=true;
  try{
    const response=await fetch(UPDATE_MANIFEST_URL,{cache:'no-store'});
    if(!response.ok)throw new Error('Update manifest পাওয়া যায়নি ('+response.status+')');
    const manifest=await response.json();
    if(!manifest.version || !/^\d+\.\d+\.\d+$/.test(manifest.version))throw new Error('Update version format সঠিক নয়');
    if(versionLabel)versionLabel.textContent='FRESH START · v'+APP_VERSION;
    if(compareVersions(manifest.version,APP_VERSION)>0){
      availableVersion=manifest.version;
      status.textContent='নতুন সংস্করণ v'+manifest.version+' পাওয়া গেছে। '+(manifest.release_notes_bn||'নতুন আপডেট প্রস্তুত।');
      applyButton.hidden=false;
    }else{
      status.textContent='আপনার অ্যাপ সর্বশেষ সংস্করণে আছে (v'+APP_VERSION+')।';
    }
  }catch(error){
    status.textContent='এখন আপডেট যাচাই করা যাচ্ছে না। ইন্টারনেট সংযোগ ও প্রকাশিত Update Manifest পরীক্ষা করুন।';
  }
}

document.getElementById('check-update')?.addEventListener('click',checkForUpdates);
document.getElementById('apply-update')?.addEventListener('click',()=>{
  if(!availableVersion)return;
  const url=new URL(window.location.href);
  url.searchParams.set('app-update',availableVersion);
  url.searchParams.set('refresh',String(Date.now()));
  window.location.replace(url.toString());
});
checkForUpdates();
