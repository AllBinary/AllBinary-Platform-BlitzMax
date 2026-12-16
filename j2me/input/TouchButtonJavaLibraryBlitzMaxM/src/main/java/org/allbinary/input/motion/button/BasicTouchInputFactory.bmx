' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses NullUtil LogUtil TouchButtonInput BasicArrayListD BasicArrayList InputFactory InputToGameKeyMapping StringMaker CommonLabels

Type BasicTouchInputFactory Extends JObject
    Field logUtil_t:LogUtil
    Field SPECIAL_BUTTON_SEVEN_TESTING_ONLY:TouchButtonInput
    Field SPECIAL_BUTTON_EIGHT_TESTING_ONLY:TouchButtonInput
    Field SPECIAL_BUTTON_SIX:TouchButtonInput
    Field SPECIAL_BUTTON_FIVE:TouchButtonInput
    Field SPECIAL_BUTTON_FOUR:TouchButtonInput
    Field SPECIAL_BUTTON_THREE:TouchButtonInput
    Field SPECIAL_BUTTON_TWO:TouchButtonInput
    Field SPECIAL_BUTTON_ONE:TouchButtonInput
    Field UP:TouchButtonInput
    Field LEFT:TouchButtonInput
    Field RIGHT:TouchButtonInput
    Field DOWN:TouchButtonInput
    Field NONE:TouchButtonInput
    Field initialized_BasicTouchInputFactory:Int
    Field list_BasicTouchInputFactory_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTouchInputFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.initialized_BasicTouchInputFactory = False
        Self.list_BasicTouchInputFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_BasicTouchInputFactory:BasicTouchInputFactory()
        Self.jfields_BasicTouchInputFactory()
        Local MAX:Int = InputFactory_S.getInstance().MAX
        Self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = New TouchButtonInput.jinit_TouchButtonInput(MAX - 41, "Button 7 - Testing Only May Cross Over Key Values")
        Self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = New TouchButtonInput.jinit_TouchButtonInput(MAX - 42, "Button 8 - Testing Only May Cross Over Key Values")
        Self.SPECIAL_BUTTON_SIX = New TouchButtonInput.jinit_TouchButtonInput(MAX - 30, "Button 6")
        Self.SPECIAL_BUTTON_FIVE = New TouchButtonInput.jinit_TouchButtonInput(MAX - 31, "Button 5")
        Self.SPECIAL_BUTTON_FOUR = New TouchButtonInput.jinit_TouchButtonInput(MAX - 32, "Button 4")
        Self.SPECIAL_BUTTON_THREE = New TouchButtonInput.jinit_TouchButtonInput(MAX - 33, "Button 3")
        Self.SPECIAL_BUTTON_TWO = New TouchButtonInput.jinit_TouchButtonInput(MAX - 34, "Button 2")
        Self.SPECIAL_BUTTON_ONE = New TouchButtonInput.jinit_TouchButtonInput(MAX - 35, "Button 1")
        Self.UP = New TouchButtonInput.jinit_TouchButtonInput(MAX - 36, "Up Button")
        Self.LEFT = New TouchButtonInput.jinit_TouchButtonInput(MAX - 37, "Left Button")
        Self.RIGHT = New TouchButtonInput.jinit_TouchButtonInput(MAX - 38, "Right Button")
        Self.DOWN = New TouchButtonInput.jinit_TouchButtonInput(MAX - 39, "Down Button")
        Self.NONE = New TouchButtonInput.jinit_TouchButtonInput(MAX - 40, "No Button")
        Return Self
    End Method
    

    Method init(inputToGameKeyMapping_l:InputToGameKeyMapping)
        If (Not Self.initialized_BasicTouchInputFactory) Then
            Self.initialized_BasicTouchInputFactory = True
            Self.list_BasicTouchInputFactory_t.add(Self.UP)
            Self.list_BasicTouchInputFactory_t.add(Self.LEFT)
            Self.list_BasicTouchInputFactory_t.add(Self.RIGHT)
            Self.list_BasicTouchInputFactory_t.add(Self.DOWN)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_TWO)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_FOUR)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_THREE)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_ONE)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_FIVE)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_SIX)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_SIX)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
            Self.list_BasicTouchInputFactory_t.add(Self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
            Self.updateAllFromList(Self.list_BasicTouchInputFactory_t, inputToGameKeyMapping_l)
        End If
    End Method
    

    Method updateAll(inputToGameKeyMapping_l:InputToGameKeyMapping)
        Self.updateAllFromList(Self.list_BasicTouchInputFactory_t, inputToGameKeyMapping_l)
    End Method
    

    Method updateAllFromList(list:BasicArrayList, inputToGameKeyMapping_l:InputToGameKeyMapping)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).appendint(list.size()).toString(), Self, "updateAll")
        Local touchButtonInput_l:TouchButtonInput
        If 1 Then
            Local index:Int = list.size() - 1
            #jl1
            While index >= 0
            touchButtonInput_l = TouchButtonInput(list.objectArray[index])
            touchButtonInput_l.update(inputToGameKeyMapping_l)
                index :- 1
            Wend
        End If
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_BasicTouchInputFactory_t
    End Method
End Type

Type BasicTouchInputFactory_S
    Global jinst:BasicTouchInputFactory_S
    Field instance:Object

    Function jc:BasicTouchInputFactory_S()
        If jinst = Null Then
            jinst = New BasicTouchInputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:BasicTouchInputFactory()
        If BasicTouchInputFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            BasicTouchInputFactory_S.jc().instance = New BasicTouchInputFactory.jinit_BasicTouchInputFactory()
        End If
        Return BasicTouchInputFactory(BasicTouchInputFactory_S.jc().instance)
    End Function
End Type

