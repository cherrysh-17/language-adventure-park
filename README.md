# 🎡 語言冒險樂園 Language Adventure Park

一座可以自由走動的 3D 遊樂園，每個遊樂設施都是一款學 **英文** 或 **韓文** 單字的小遊戲。

![語言冒險樂園大廳](docs/images/lobby.jpg)

## ▶️ 立即遊玩

- **線上版**：<https://cherrysh-17.github.io/language-adventure-park/>
- **下載版**：下載本專案後，用 Chrome 或 Edge 直接開啟 `public/index.html`，不需要安裝任何東西，也可以離線遊玩。

## ✨ 遊戲特色

### 🎡 在樂園裡邊逛邊學

用 WASD／方向鍵（手機用左下搖桿）走動，拖曳旋轉視角，走到設施前就能開始遊戲。

![3D 樂園](docs/images/park.jpg)

### 🎮 10 種單字遊戲＋錯題書屋

| 設施 | 玩法 |
|---|---|
| 🎡 摩天輪 | 四選一單字挑戰 |
| 🎠 旋轉木馬 | 聽發音選單字 |
| 🎈 氣球射擊 | 點破寫著正確單字的 3D 氣球 |
| 🃏 翻牌屋 | 單字和意思翻牌配對 |
| 🐉 魔王城堡 | 答對攻擊魔王，答錯被反擊 |
| 🧩 拼字工坊 | 把打亂的字母或音節拼回來 |
| 🐹 地鼠農場 | 打中舉著正確單字的地鼠 |
| 🚀 太空站 | 打字擊落落下的單字 |
| 🐍 蛇蛇花園 | 控制小蛇只吃正確的單字 |
| 📚 學習圖書館 | 翻單字卡、聽發音、自評熟悉度 |
| 📕 錯題書屋 | 所有遊戲答錯的單字都收在這裡，可以集中複習 |

### 📖 英文＋韓文，新手級加三種難度、多種主題

- **新手級**從字母開始：英文練 26 個字母的大小寫和自然拼讀（短母音、長母音拼法），韓文練母音、子音到拼出第一個韓文字。
- 英文約 2,000 個單字，分成初級、中級、進階；韓文 145 字（入門音節 25 個，初級、中級各 60 字）。
- 單字依主題分類（食物、自然、校園、旅行、人物……），可以只練單一主題。
- 大部分單字附有例句和中文翻譯，答錯時會顯示例句幫助記憶。

![答錯時顯示例句](docs/images/quiz.jpg)

### 🔥 連續學習與星星商店

- 每天完成任一場遊戲就算打卡，連續 3、7、14、30 天會得到星星獎勵。
- 用星星在商店買帽子、衣服和背包顏色，3D 角色會馬上換上；也能買「保護卡」保住連續紀錄。

| 星星商店 | 學習日曆 |
|---|---|
| ![星星商店](docs/images/shop.jpg) | ![連續學習日曆](docs/images/streak.jpg) |

![商店的四款帽子](docs/images/hats.jpg)

### 👫 好友排行與更多內容

- 加好友、看彼此的學習進度，各設施有 S／A／B／C 評級和好友排行榜。
- 每日任務、成就與稱號、隱藏星星和寶箱收集圖鑑。
- 晴天、雨天、下雪、櫻花季四種天氣，以及白天和夜晚。

## 🕹️ 操作方式

| 動作 | 電腦 | 手機 |
|---|---|---|
| 移動 | WASD／方向鍵 | 左下搖桿 |
| 旋轉視角 | 滑鼠拖曳 | 手指拖曳 |
| 縮放 | 滾輪 | — |
| 進入設施、開寶箱 | 靠近後按 E | 點畫面上的提示 |
| 作答 | 數字鍵 1～4 | 點選選項 |
| 暫停 | Esc | 暫停按鈕 |

## 📁 專案結構

```
├── index.html              # GitHub Pages 入口，會自動轉到 public/
├── public/index.html       # 遊戲本體（單一 HTML，已內建 3D 引擎和音樂）
├── firebase.json           # Firebase Hosting 與模擬器設定
├── firestore.rules         # 雲端資料庫存取規則
├── firestore.indexes.json  # 雲端資料庫索引設定
├── start-demo.cmd          # Windows 本機測試雲端帳號用
└── docs/
    ├── GUIDE.md            # 完整使用說明（評級規則、部署、帳號移轉）
    └── images/             # README 截圖
```

## 🛠️ 使用技術

- **Three.js**：3D 樂園場景與角色
- **HTML／CSS／JavaScript**：遊戲介面與玩法，不使用框架
- **Web Speech API**：單字和例句發音
- **Firebase**（選用）：Google 登入、雲端存檔、好友與排行榜

## ☁️ 雲端帳號與好友排行（選用）

直接開啟或放在 GitHub Pages 時，可以用「本機訪客」遊玩，進度存在目前的瀏覽器。
若要讓不同電腦用 Google 帳號同步進度、和好友比排行，需要另外建立 Firebase 專案，步驟見 [完整使用說明](docs/GUIDE.md#正式上線與跨裝置登入)。

如果想在 GitHub Pages 上使用雲端功能：

1. 依說明建立 Firebase 專案、部署 Firestore 規則。
2. 把 Firebase 的 Web 設定 JSON 填入 `public/index.html` 中 `id="park-firebase-config"` 那一行（取代 `null`）。
3. 到 Firebase **Authentication → Settings → Authorized domains** 加入 `cherrysh-17.github.io`。

## 📄 授權

- 3D 引擎 Three.js 採用 MIT 授權，見 [THREE-LICENSE.txt](THREE-LICENSE.txt)。
