//
//  ContentView.swift
//  20250902
//
//  Created by Ting yun Hsiao on 2025/9/2.
//

import SwiftUI

struct ContentView: View {
    @State private var choices: anime?
    
    let animes=[
        anime(name: "刀劍神域", image: "刀劍神域海報"),
        anime(name: """
        不時輕聲地以俄語遮羞的
鄰座艾莉同學
""", image: "不時海報"),
        anime(name: """
              關於我在無意間
              被隔壁的天使變成廢柴這件事
              """, image: "天使海報"),
        anime(name: """
去參加聯誼，
卻發現完全沒有女生在場
""", image: "去聯誼海報"),
        anime(name: "古見同學是溝通魯蛇。", image: "古見同學海報"),
        anime(name: "四月是你的謊言", image: "四月海報"),
        anime(name: "她去公爵家的理由", image:"她去公爵家的理由海報"),
        anime(name: "式守同學不只可愛而已", image: "式守同學海報"),
        anime(name: "【我推的孩子】", image: "我推海報"),
        anime(name: "Silent Witch 沉默魔女的祕密", image: "沈默魔女海報"),
        anime(name: "WIND BREAKER—防風少年—", image: "防風海報"),
        anime(name: "咒術迴戰", image: "咒術海報"),
        anime(name: "夜櫻家大作戰", image: "夜櫻海報"),
        anime(name: "我的幸福婚約", image:"幸福婚約海報"),
        anime(name: "葬送的芙莉蓮", image: "芙莉蓮海報"),
        anime(name: "指尖相觸，戀戀不捨", image: "指尖相觸海報"),
        anime(name: "公爵千金的家庭教師", image: "家庭教師海報"),
        anime(name: "能幹貓今天也憂鬱", image: "能幹貓海報"),
        anime(name: "鬼滅之刃刀匠村篇", image: "鬼滅刀匠村海報"),
        anime(name: "堀與宮村", image: "堀與宮村海報"),
        anime(name: """
轉生為第七王子，
隨心所欲的魔法學習之路
""", image:"第七王子海報"),
        anime(name: "Lycoris Recoil 莉可麗絲", image: "莉可麗絲海報"),
        anime(name: "我家有個魚乾妹", image: "魚乾妹海報"),
        anime(name: "SPY×FAMILY間諜家家酒", image: "間諜家家酒海報"),
        anime(name: "義妹生活", image: "義妹生活海報"),
        anime(name: "歡迎來到實力至上主義的教室", image: "實教海報"),
        anime(name: """
              輝夜姬想讓人告白
              ～天才們的戀愛頭腦戰～
""", image: "輝夜姬海報"),
        anime(name: """
輪迴七次的惡役千金，
在前敵國享受隨心所欲的新婚生活
""", image:"輪迴七次海報"),
        anime(name: "薰香花朵凛然綻放", image: "薰香海報"),
        anime(name: "藥師少女的獨語", image: "藥師海報"),
        anime(name: "繼母的拖油瓶是我的前女友", image: "繼母的拖油瓶海報"),
        anime(name: "魔法科高中的劣等生", image: "魔劣海報"),
        anime(name: "戀上換裝娃娃", image: "戀上換裝娃娃海報"),
        anime(name: "和山田談場Lv999的戀愛", image:"lv999海報")
    ]
    var body: some View {
        ZStack {
            Image("back")
        
            VStack {
                Button("今天要看哪部?") {
                    choices = animes.randomElement()
                }
                .buttonBorderShape(.capsule)
                .buttonStyle(.borderedProminent)
                .tint(.cyan)
                .font(.title)
                if choices != nil {
                    let choice = choices!
                    Image(choice.image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300)
                    Text(choice.name)
                        .font(.title)
                        .foregroundStyle(.color)
                }
                
            }
        }
    }
}

#Preview {
    ContentView()
}
