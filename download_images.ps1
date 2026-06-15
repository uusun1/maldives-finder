# Maldives Finder - 이미지 일괄 다운로드 (Windows PowerShell)
# 사용법: 이 파일을 index.html 과 같은 폴더에 두고,
#        PowerShell에서  ./download_images.ps1  실행
#        (실행이 막히면 먼저:  Set-ExecutionPolicy -Scope Process Bypass )
New-Item -ItemType Directory -Force -Path images | Out-Null
Write-Host "이미지 25장을 내려받습니다..."
$list = @(
  @{u="https://images.unsplash.com/photo-1694786001018-b43efc0a7983?w=1600&q=72&auto=format&fit=crop"; f="images/hero.jpg"},
  @{u="https://images.unsplash.com/photo-1753939223042-872934ffda15?w=900&q=70&auto=format&fit=crop"; f="images/1753939223042-872934ffda15.jpg"},
  @{u="https://images.unsplash.com/photo-1573843981267-be1999ff37cd?w=900&q=70&auto=format&fit=crop"; f="images/1573843981267-be1999ff37cd.jpg"},
  @{u="https://images.unsplash.com/photo-1590523277543-a94d2e4eb00b?w=900&q=70&auto=format&fit=crop"; f="images/1590523277543-a94d2e4eb00b.jpg"},
  @{u="https://images.unsplash.com/photo-1698726654908-834d3a5330d8?w=900&q=70&auto=format&fit=crop"; f="images/1698726654908-834d3a5330d8.jpg"},
  @{u="https://images.unsplash.com/photo-1602002418679-43121356bf41?w=900&q=70&auto=format&fit=crop"; f="images/1602002418679-43121356bf41.jpg"},
  @{u="https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=900&q=70&auto=format&fit=crop"; f="images/1514282401047-d79a71a590e8.jpg"},
  @{u="https://images.unsplash.com/photo-1675154092378-1ca4978ec6a5?w=900&q=70&auto=format&fit=crop"; f="images/1675154092378-1ca4978ec6a5.jpg"},
  @{u="https://images.unsplash.com/photo-1544550581-5f7ceaf7f992?w=900&q=70&auto=format&fit=crop"; f="images/1544550581-5f7ceaf7f992.jpg"},
  @{u="https://images.unsplash.com/photo-1713530614621-2bdaab8da2ee?w=900&q=70&auto=format&fit=crop"; f="images/1713530614621-2bdaab8da2ee.jpg"},
  @{u="https://images.unsplash.com/photo-1594609878939-6c0e56bef49b?w=900&q=70&auto=format&fit=crop"; f="images/1594609878939-6c0e56bef49b.jpg"},
  @{u="https://images.unsplash.com/photo-1561571994-3c61c554181a?w=900&q=70&auto=format&fit=crop"; f="images/1561571994-3c61c554181a.jpg"},
  @{u="https://images.unsplash.com/photo-1551918120-9739cb430c6d?w=900&q=70&auto=format&fit=crop"; f="images/1551918120-9739cb430c6d.jpg"},
  @{u="https://images.unsplash.com/photo-1730944524570-44f1c584fd54?w=900&q=70&auto=format&fit=crop"; f="images/1730944524570-44f1c584fd54.jpg"},
  @{u="https://images.unsplash.com/photo-1547528114-f4daa226e256?w=900&q=70&auto=format&fit=crop"; f="images/1547528114-f4daa226e256.jpg"},
  @{u="https://images.unsplash.com/photo-1512100356356-de1b84283e18?w=900&q=70&auto=format&fit=crop"; f="images/1512100356356-de1b84283e18.jpg"},
  @{u="https://images.unsplash.com/photo-1605216744749-bde9b1747628?w=900&q=70&auto=format&fit=crop"; f="images/1605216744749-bde9b1747628.jpg"},
  @{u="https://images.unsplash.com/photo-1544473243-618f55d06792?w=900&q=70&auto=format&fit=crop"; f="images/1544473243-618f55d06792.jpg"},
  @{u="https://images.unsplash.com/photo-1576158831003-d41033ec31fd?w=900&q=70&auto=format&fit=crop"; f="images/1576158831003-d41033ec31fd.jpg"},
  @{u="https://images.unsplash.com/photo-1682308999971-208126ba75ec?w=900&q=70&auto=format&fit=crop"; f="images/1682308999971-208126ba75ec.jpg"},
  @{u="https://images.unsplash.com/photo-1578922746465-3a80a228f223?w=900&q=70&auto=format&fit=crop"; f="images/1578922746465-3a80a228f223.jpg"},
  @{u="https://images.unsplash.com/photo-1620483829312-71b2ec172fd0?w=900&q=70&auto=format&fit=crop"; f="images/1620483829312-71b2ec172fd0.jpg"},
  @{u="https://images.unsplash.com/photo-1643856555886-76dca68e5322?w=900&q=70&auto=format&fit=crop"; f="images/1643856555886-76dca68e5322.jpg"},
  @{u="https://images.unsplash.com/photo-1650024675203-ebc16b5e998f?w=900&q=70&auto=format&fit=crop"; f="images/1650024675203-ebc16b5e998f.jpg"},
  @{u="https://images.unsplash.com/photo-1561729765-1acdc0b2ffe7?w=900&q=70&auto=format&fit=crop"; f="images/1561729765-1acdc0b2ffe7.jpg"}
)
foreach ($i in $list) { Invoke-WebRequest -Uri $i.u -OutFile $i.f; Write-Host "  ok" $i.f }
Write-Host "완료! images 폴더를 확인하세요."
