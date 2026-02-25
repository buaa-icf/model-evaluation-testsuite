/*
 *   Copyright (c) 2025 Huawei Device Co., Ltd.
 *   Licensed under the Apache License, Version 2.0 (the "License");
 *   you may not use this file except in compliance with the License.
 *   You may obtain a copy of the License at
 *
 *       http://www.apache.org/licenses/LICENSE-2.0
 *
 *   Unless required by applicable law or agreed to in writing, software
 *   distributed under the License is distributed on an "AS IS" BASIS,
 *   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *   See the License for the specific language governing permissions and
 *   limitations under the License.
 */

export interface QAndAData{
  questionTitle: string
  answerStr: string
  answerNum: number
  doctorHeadPortrait: ResourceStr
  doctorFirstName: string
  readNum: number
}

export const QAndAList: QAndAData[] = [
  {
    questionTitle: '姨妈来十几天正常吗？',
    answerStr: '您好！异常出血建议首先排查怀孕，排除幻云后考虑魏月经淋漓不尽，一方面考虑有妇科炎症感染、肌瘤、囊肿的情况，另一方面是黄体功能不好导致的，出血较久，最好先去妇科查一下彩超看看子宫附件情况，在医生指导下对症止血。',
    answerNum: 4,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '李',
    readNum: 2456
  },
  {
    questionTitle: '姨妈推迟五六天是为什么？',
    answerStr: '您好！月经推迟一周内其实属于正常范围，月经推迟常见原因有生理因素及病理因素。生理因素包括熬夜、节食减肥、情绪紧张、压力过大、疫苗接种等等，病理因素包括内分泌失调、内膜过薄等。',
    answerNum: 10,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '吴',
    readNum: 1258
  },
  {
    questionTitle: '经期来了可以吃酸奶吗？',
    answerStr: '您好！酸奶如果是凉的是不能喝的，常温的在经期也是最好别喝，经期最好吃一些温热的食物及饮品，尤其痛经明显的时候，比如热年奶，或者加热的酸奶，冷的不要喝，可能加重痛经。',
    answerNum: 1,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '吴',
    readNum: 820
  },
  {
    questionTitle: '上次姨妈完事没几天 道一擦有点出血 持续了好几天 出现姨妈推迟12天',
    answerStr: '您好！月经推迟一周内其实属于正常范围，月经推迟常见原因有生理因素及病理因素。生理因素包括熬夜、节食减肥、情绪紧张、压力过大、疫苗接种等等，病理因素包括内分泌失调、内膜过薄等。',
    answerNum: 3,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '邓',
    readNum: 1458
  },
  {
    questionTitle: '孕十周孕酮偏低吗？',
    answerStr: '孕酮是脉冲式释放的，血值波动较大。评估胚胎发育情况还需结合彩超、hcg以及临床表现综合分析。如果彩超显示胚胎发育正常，没有出血腹痛，定期检查就行。',
    answerNum: 16,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '周',
    readNum: 461
  },
  {
    questionTitle: '毓婷吃了之后24小时又爱爱了，无措施，会怀孕吗？',
    answerStr: '吃过紧急避孕药后又同房是否会怀孕需要根据具体情况判断,如果女性服用紧急避孕药后又同房,且没有做好避孕措施,可能会怀孕,如果女性服用紧急避孕药后又同房,且做好避孕措施,则不会怀孕。',
    answerNum: 15,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '张',
    readNum: 475
  },
  {
    questionTitle: '第一次出现大便出血怎么办！？',
    answerStr: '正常现象 如果在平时生活中吃了带红色的食物,比如红心火龙果,在大便时会导致大便是红色的,像初次便血。这是一种正常的现象,做特殊治疗,一般在停止使用后,症状会逐渐的消失。',
    answerNum: 21,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '希',
    readNum: 854
  },
  {
    questionTitle: '请问你们有胎动吗？',
    answerStr: '比较敏感的妈妈,或者是经产妇的孕妈妈,有的时候在三四个月以后,就会感觉到胎动。但是,如果腹壁比较厚,体态比较丰满,体重指数偏大的孕妇,有的时候到20周都不能感觉到胎动,而且胎动的频率和强度因人而异。 往往在怀孕28周之前,胎动的规律并不明显,一般情况下出现的频率会逐渐增加,往往早晨、上午和中午略微少一点,晚上临睡觉,也就九、十点钟左右,胎动比较频繁。',
    answerNum: 21,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '希',
    readNum: 854
  },
  {
    questionTitle: '月经量少是怎么回事？',
    answerStr: '月经量少的原因包括器质性病变、内分泌异常、医源性因素以及精神心理因素等。 疾病因素：生殖系统器质性疾病包括宫腔粘连、子宫内膜异常和子宫发育不良；内分泌异：常包括PCOS、高泌乳素血症和早发性卵巢功能不全；医源性因素包括使用宫内节育器、放化疗、使用性激素类药物类药。精神心理因素：精神压抑、紧张、忧虑、情感变化等，可引起神经内分泌障碍，可能引起经量减少甚至闭经。',
    answerNum: 21,
    doctorHeadPortrait: $r('app.media.ic_person'),
    doctorFirstName: '希',
    readNum: 854
  }
]

