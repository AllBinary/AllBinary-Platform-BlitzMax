' Generated Code Do Not Modify
' package javax.microedition.lcdui
' juses MIDPUtil Image

Type ChoiceGroupImageFactory Extends JObject
    Field multiOff_ChoiceGroupImageFactory:Int[]
    Field multiOn_ChoiceGroupImageFactory:Int[]
    Field radioOff_ChoiceGroupImageFactory:Int[]
    Field radioOn_ChoiceGroupImageFactory:Int[]
    Field midpUtil_ChoiceGroupImageFactory_t:MIDPUtil
    Field imgMultiOffO_ChoiceGroupImageFactory:Image
    Field imgMultiOnO_ChoiceGroupImageFactory:Image
    Field imgRadioOffO_ChoiceGroupImageFactory:Image
    Field imgRadioOnO_ChoiceGroupImageFactory:Image
    Field imgMultiOff:Image
    Field imgMultiOn:Image
    Field imgRadioOff:Image
    Field imgRadioOn:Image
    Field imageArray_ChoiceGroupImageFactory:Image[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ChoiceGroupImageFactory()
        Self.multiOff_ChoiceGroupImageFactory = [Int(JR.toByte(Int(-119))), Int(80), Int(78), Int(71), Int(13), Int(10), Int(26), Int(10), Int(0), Int(0), Int(0), Int(13), Int(73), Int(72), Int(68), Int(82), Int(0), Int(0), Int(0), Int(10), Int(0), Int(0), Int(0), Int(11), Int(2), Int(3), Int(0), Int(0), Int(0), Int(59), Int(0), Int(JR.toByte(Int(-12))), Int(JR.toByte(Int(-117))), Int(0), Int(0), Int(0), Int(6), Int(80), Int(76), Int(84), Int(69), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-57))), Int(75), Int(JR.toByte(Int(-33))), Int(JR.toByte(Int(-8))), Int(0), Int(0), Int(0), Int(30), Int(73), Int(68), Int(65), Int(84), Int(120), Int(JR.toByte(Int(-38))), Int(99), Int(96), Int(96), Int(96), Int(96), Int(12), Int(101), Int(JR.toByte(Int(-8))), Int(JR.toByte(Int(-51))), Int(JR.toByte(Int(-32))), Int(JR.toByte(Int(-64))), Int(32), Int(JR.toByte(Int(-64))), Int(JR.toByte(Int(-60))), Int(JR.toByte(Int(-64))), Int(JR.toByte(Int(-64))), Int(JR.toByte(Int(-128))), Int(11), Int(51), Int(JR.toByte(Int(-122))), Int(50), Int(JR.toByte(Int(-4))), Int(6), Int(0), Int(63), Int(116), Int(3), Int(1), Int(53), Int(JR.toByte(Int(-108))), Int(39), Int(JR.toByte(Int(-26))), Int(0), Int(0), Int(0), Int(0), Int(73), Int(69), Int(78), Int(68), Int(JR.toByte(Int(-82))), Int(66), Int(96), Int(JR.toByte(Int(-126)))]
        Self.multiOn_ChoiceGroupImageFactory = [Int(JR.toByte(Int(-119))), Int(80), Int(78), Int(71), Int(13), Int(10), Int(26), Int(10), Int(0), Int(0), Int(0), Int(13), Int(73), Int(72), Int(68), Int(82), Int(0), Int(0), Int(0), Int(10), Int(0), Int(0), Int(0), Int(11), Int(2), Int(3), Int(0), Int(0), Int(0), Int(59), Int(0), Int(JR.toByte(Int(-12))), Int(JR.toByte(Int(-117))), Int(0), Int(0), Int(0), Int(12), Int(80), Int(76), Int(84), Int(69), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-69))), Int(106), Int(106), Int(106), Int(2), Int(2), Int(2), Int(106), Int(JR.toByte(Int(-103))), Int(14), Int(JR.toByte(Int(-47))), Int(0), Int(0), Int(0), Int(53), Int(73), Int(68), Int(65), Int(84), Int(120), Int(JR.toByte(Int(-38))), Int(99), Int(96), Int(96), Int(124), Int(JR.toByte(Int(-64))), Int(JR.toByte(Int(-16))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-77))), Int(3), Int(JR.toByte(Int(-45))), Int(65), Int(JR.toByte(Int(-111))), Int(15), Int(76), Int(12), Int(108), Int(12), Int(76), Int(12), Int(JR.toByte(Int(-4))), Int(12), Int(76), Int(12), Int(18), Int(12), Int(76), Int(JR.toByte(Int(-68))), Int(127), Int(24), Int(JR.toByte(Int(-104))), Int(126), Int(45), Int(96), Int(96), Int(JR.toByte(Int(-7))), Int(JR.toByte(Int(-11))), Int(JR.toByte(Int(-109))), Int(JR.toByte(Int(-127))), Int(JR.toByte(Int(-23))), Int(JR.toByte(Int(-65))), Int(3), Int(3), Int(JR.toByte(Int(-29))), Int(127), Int(JR.toByte(Int(-122))), Int(JR.toByte(Int(-113))), Int(0), Int(5), Int(37), Int(12), Int(JR.toByte(Int(-34))), Int(1), Int(JR.toByte(Int(-99))), Int(JR.toByte(Int(-83))), Int(100), Int(0), Int(0), Int(0), Int(0), Int(73), Int(69), Int(78), Int(68), Int(JR.toByte(Int(-82))), Int(66), Int(96), Int(JR.toByte(Int(-126)))]
        Self.radioOff_ChoiceGroupImageFactory = [Int(JR.toByte(Int(-119))), Int(80), Int(78), Int(71), Int(13), Int(10), Int(26), Int(10), Int(0), Int(0), Int(0), Int(13), Int(73), Int(72), Int(68), Int(82), Int(0), Int(0), Int(0), Int(11), Int(0), Int(0), Int(0), Int(11), Int(2), Int(3), Int(0), Int(0), Int(0), Int(JR.toByte(Int(-44))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-97))), Int(JR.toByte(Int(-75))), Int(0), Int(0), Int(0), Int(9), Int(80), Int(76), Int(84), Int(69), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-69))), Int(106), Int(106), Int(106), Int(JR.toByte(Int(-44))), Int(13), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-24))), Int(0), Int(0), Int(0), Int(42), Int(73), Int(68), Int(65), Int(84), Int(120), Int(JR.toByte(Int(-38))), Int(99), Int(96), Int(90), Int(JR.toByte(Int(-59))), Int(JR.toByte(Int(-64))), Int(32), Int(JR.toByte(Int(-63))), Int(48), Int(JR.toByte(Int(-127))), Int(65), Int(JR.toByte(Int(-127))), Int(65), Int(JR.toByte(Int(-127))), Int(41), Int(JR.toByte(Int(-127))), Int(JR.toByte(Int(-31))), Int(5), Int(19), Int(3), Int(3), Int(3), Int(50), Int(102), Int(80), Int(96), Int(80), Int(96), Int(JR.toByte(Int(-6))), Int(JR.toByte(Int(-63))), Int(80), Int(JR.toByte(Int(-64))), Int(JR.toByte(Int(-64))), Int(JR.toByte(Int(-76))), Int(JR.toByte(Int(-118))), Int(1), Int(0), Int(113), Int(24), Int(5), Int(61), Int(73), Int(JR.toByte(Int(-68))), Int(JR.toByte(Int(-100))), Int(98), Int(0), Int(0), Int(0), Int(0), Int(73), Int(69), Int(78), Int(68), Int(JR.toByte(Int(-82))), Int(66), Int(96), Int(JR.toByte(Int(-126)))]
        Self.radioOn_ChoiceGroupImageFactory = [Int(JR.toByte(Int(-119))), Int(80), Int(78), Int(71), Int(13), Int(10), Int(26), Int(10), Int(0), Int(0), Int(0), Int(13), Int(73), Int(72), Int(68), Int(82), Int(0), Int(0), Int(0), Int(11), Int(0), Int(0), Int(0), Int(11), Int(2), Int(3), Int(0), Int(0), Int(0), Int(JR.toByte(Int(-44))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-97))), Int(JR.toByte(Int(-75))), Int(0), Int(0), Int(0), Int(12), Int(80), Int(76), Int(84), Int(69), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-1))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-69))), Int(JR.toByte(Int(-69))), Int(106), Int(106), Int(106), Int(2), Int(2), Int(2), Int(106), Int(JR.toByte(Int(-103))), Int(14), Int(JR.toByte(Int(-47))), Int(0), Int(0), Int(0), Int(50), Int(73), Int(68), Int(65), Int(84), Int(120), Int(JR.toByte(Int(-38))), Int(5), Int(JR.toByte(Int(-63))), Int(65), Int(13), Int(0), Int(32), Int(12), Int(4), Int(JR.toByte(Int(-63))), Int(JR.toByte(Int(-19))), Int(JR.toByte(Int(-11))), Int(JR.toByte(Int(-117))), Int(1), Int(18), Int(68), Int(JR.toByte(Int(-100))), Int(10), Int(52), Int(19), Int(94), Int(72), Int(64), Int(17), Int(101), Int(JR.toByte(Int(-122))), Int(44), Int(JR.toByte(Int(-44))), Int(JR.toByte(Int(-29))), Int(98), Int(JR.toByte(Int(-52))), Int(89), Int(77), Int(JR.toByte(Int(-102))), Int(40), Int(2), Int(85), Int(JR.toByte(Int(-95))), Int(JR.toByte(Int(-73))), Int(JR.toByte(Int(-63))), Int(JR.toByte(Int(-104))), Int(JR.toByte(Int(-63))), Int(37), Int(JR.toByte(Int(-117))), Int(15), Int(JR.toByte(Int(-40))), Int(119), Int(10), Int(41), Int(78), Int(26), Int(JR.toByte(Int(-79))), Int(59), Int(0), Int(0), Int(0), Int(0), Int(73), Int(69), Int(78), Int(68), Int(JR.toByte(Int(-82))), Int(66), Int(96), Int(JR.toByte(Int(-126)))]
        Self.midpUtil_ChoiceGroupImageFactory_t = MIDPUtil_S.getInstance()
        Self.imgMultiOffO_ChoiceGroupImageFactory = Self.midpUtil_ChoiceGroupImageFactory_t.createImageFromByteArray(Self.multiOff_ChoiceGroupImageFactory, 0, Self.multiOff_ChoiceGroupImageFactory.Length)
        Self.imgMultiOnO_ChoiceGroupImageFactory = Self.midpUtil_ChoiceGroupImageFactory_t.createImageFromByteArray(Self.multiOn_ChoiceGroupImageFactory, 0, Self.multiOn_ChoiceGroupImageFactory.Length)
        Self.imgRadioOffO_ChoiceGroupImageFactory = Self.midpUtil_ChoiceGroupImageFactory_t.createImageFromByteArray(Self.radioOff_ChoiceGroupImageFactory, 0, Self.radioOff_ChoiceGroupImageFactory.Length)
        Self.imgRadioOnO_ChoiceGroupImageFactory = Self.midpUtil_ChoiceGroupImageFactory_t.createImageFromByteArray(Self.radioOn_ChoiceGroupImageFactory, 0, Self.radioOn_ChoiceGroupImageFactory.Length)
        Self.imgMultiOff = Self.imgMultiOffO_ChoiceGroupImageFactory
        Self.imgMultiOn = Self.imgMultiOnO_ChoiceGroupImageFactory
        Self.imgRadioOff = Self.imgRadioOffO_ChoiceGroupImageFactory
        Self.imgRadioOn = Self.imgRadioOnO_ChoiceGroupImageFactory
        Self.imageArray_ChoiceGroupImageFactory = [Image(Self.imgMultiOff), Image(Self.imgMultiOn), Image(Self.imgRadioOff), Image(Self.imgRadioOn)]
    End Method

    Method jinit_ChoiceGroupImageFactory:ChoiceGroupImageFactory()
        Self.jfields_ChoiceGroupImageFactory()
        Return Self
    End Method
    

    Method getImageArray:Image[]()
        Return Self.imageArray_ChoiceGroupImageFactory
    End Method
    

    Method init(imageArray:Image[])
        Self.imgMultiOff = imageArray[0]
        Self.imageArray_ChoiceGroupImageFactory[0] = Self.imgMultiOff
        Self.imgMultiOn = imageArray[1]
        Self.imageArray_ChoiceGroupImageFactory[1] = Self.imgMultiOn
        Self.imgRadioOff = imageArray[2]
        Self.imageArray_ChoiceGroupImageFactory[2] = Self.imgRadioOff
        Self.imgRadioOn = imageArray[3]
        Self.imageArray_ChoiceGroupImageFactory[3] = Self.imgRadioOn
    End Method
End Type

Type ChoiceGroupImageFactory_S
    Global jinst:ChoiceGroupImageFactory_S
    Field instance:ChoiceGroupImageFactory

    Function jc:ChoiceGroupImageFactory_S()
        If jinst = Null Then
            jinst = New ChoiceGroupImageFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ChoiceGroupImageFactory.jinit_ChoiceGroupImageFactory()
    End Method
    

    Function getInstance:ChoiceGroupImageFactory()
        Return ChoiceGroupImageFactory_S.jc().instance
    End Function
End Type

