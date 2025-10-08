import { cryptoFramework } from '@kit.CryptoArchitectureKit';

@Entry
@Component
struct Index {
  @State message: string = 'Roll Dice!'
  @State diceResult: number = 1
  @State isRolling: boolean = false

  generateSecureRandomNumber(min: number, max: number): number {
    try {
      const rand = cryptoFramework.createRandom();
      const randDataBlob = rand.generateRandomSync(1);

      if (!randDataBlob || !randDataBlob.data || randDataBlob.data.length === 0) {
        throw new Error('Failed to generate random bytes');
      }

      const randomByte = new Uint8Array(randDataBlob.data)[0];
      const range = max - min + 1;
      const result = min + (randomByte % range);

      return Math.max(min, Math.min(max, result));

    } catch (error) {
      console.error('Secure random failed, using fallback:', error);
      return min + Math.floor(Math.random() * (max - min + 1));
    }
  }

  async rollDice() {
    if (this.isRolling) {
      return;
    }

    this.isRolling = true;
    this.message = 'Rolling...';

    await new Promise<void>(resolve => setTimeout(resolve, 300));

    this.diceResult = this.generateSecureRandomNumber(1, 6);
    this.message = `${this.diceResult}`;

    console.log(`Dice rolled: ${this.diceResult}`);
    this.isRolling = false;
  }

  build() {
    Column() {
      Text('Dice')
        .fontSize(14)
        .fontColor(Color.White)
        .margin({ top: 15, bottom: 10 })

      Stack() {
        Circle({ width: 80, height: 80 })
          .fill('#2a2a2a')
          .stroke(Color.White)
          .strokeWidth(2)

        Text(`${this.diceResult}`)
          .fontSize(36)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
      }
      .margin({ top: 5, bottom: 15 })

      Text(this.message)
        .fontSize(12)
        .fontColor(this.isRolling ? Color.Yellow : Color.White)
        .margin({ bottom: 15 })
        .height(18)

      Button() {
        Text('🎲')
          .fontSize(20)
      }
      .onClick(() => this.rollDice())
      .width(50)
      .height(50)
      .backgroundColor('#4CAF50')
      .borderRadius(25)
      .opacity(this.isRolling ? 0.6 : 1)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor('#121212')
  }
}