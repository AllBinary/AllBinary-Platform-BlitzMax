' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses CurrentlyPressedTouchButtonSingleton StringUtil StringMaker CommonSeps TouchButtonInput GPoint

Type CurrentlyPressedTouchButtonSingletonDebug Extends CurrentlyPressedTouchButtonSingleton
    Field string__CurrentlyPressedTouchButtonSingletonDebug_t:String
    Field listString_CurrentlyPressedTouchButtonSingletonDebug:String
    Field appendText_CurrentlyPressedTouchButtonSingletonDebug:String
    Field PRESSED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug:String
    Field PRESSED_AND_NOT_FIRED_CurrentlyPressedTouchButtonSingletonDebug:String
    Field ASSOCIATED_RELEASED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug:String
    Field RELEASED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug:String
    Field RELEASED_AND_FIRED_2_CurrentlyPressedTouchButtonSingletonDebug:String
    Field RELEASED_AND_NOT_FIRED_CurrentlyPressedTouchButtonSingletonDebug:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CurrentlyPressedTouchButtonSingletonDebug()
        Self.string__CurrentlyPressedTouchButtonSingletonDebug_t = StringUtil_S.getInstance().EMPTY_STRING
        Self.listString_CurrentlyPressedTouchButtonSingletonDebug = StringUtil_S.getInstance().EMPTY_STRING
        Self.appendText_CurrentlyPressedTouchButtonSingletonDebug = StringUtil_S.getInstance().EMPTY_STRING
        Self.PRESSED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug = "pressed & fired"
        Self.PRESSED_AND_NOT_FIRED_CurrentlyPressedTouchButtonSingletonDebug = "pressed in button but not fired"
        Self.ASSOCIATED_RELEASED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug = "assoc. rel & fired"
        Self.RELEASED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug = "rel & fired 1"
        Self.RELEASED_AND_FIRED_2_CurrentlyPressedTouchButtonSingletonDebug = "rel & fired 2"
        Self.RELEASED_AND_NOT_FIRED_CurrentlyPressedTouchButtonSingletonDebug = "rel & not fired"
    End Method

    Method jinit_CurrentlyPressedTouchButtonSingletonDebug:CurrentlyPressedTouchButtonSingletonDebug()
        Self.jinit_CurrentlyPressedTouchButtonSingleton()
        Self.jfields_CurrentlyPressedTouchButtonSingletonDebug()
        Return Self
    End Method
    

    Method appendTouchButtonInput(append:String, touchButtonInput_l:TouchButtonInput)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(touchButtonInput_l.toString())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(append)
        Self.appendText_CurrentlyPressedTouchButtonSingletonDebug = stringBuffer.toString()
        Self.string__CurrentlyPressedTouchButtonSingletonDebug_t = New StringMaker.jinit_StringMaker().append(Self.listString_CurrentlyPressedTouchButtonSingletonDebug).append(Self.appendText_CurrentlyPressedTouchButtonSingletonDebug).toString()
    End Method
    

    Method append(append:String)
        Self.appendText_CurrentlyPressedTouchButtonSingletonDebug = New StringMaker.jinit_StringMaker().append(Self.appendText_CurrentlyPressedTouchButtonSingletonDebug).append(append).toString()
        Self.string__CurrentlyPressedTouchButtonSingletonDebug_t = New StringMaker.jinit_StringMaker().append(Self.listString_CurrentlyPressedTouchButtonSingletonDebug).append(Self.appendText_CurrentlyPressedTouchButtonSingletonDebug).toString()
    End Method
    

    Method clearLog(x:Int, y:Int)
        Self.appendText_CurrentlyPressedTouchButtonSingletonDebug = New StringMaker.jinit_StringMaker().append(GPoint_S.toStringStatic(x, y, 0)).append(CommonSeps_S.getInstance().SPACE).toString()
        Self.string__CurrentlyPressedTouchButtonSingletonDebug_t = New StringMaker.jinit_StringMaker().append(Self.listString_CurrentlyPressedTouchButtonSingletonDebug).append(Self.appendText_CurrentlyPressedTouchButtonSingletonDebug).toString()
    End Method
    

    Method releaseAndNotFired()
        Self.append(Self.RELEASED_AND_NOT_FIRED_CurrentlyPressedTouchButtonSingletonDebug)
    End Method
    

    Method releaseAndFired(touchButtonInput_l:TouchButtonInput)
        Self.appendTouchButtonInput(Self.RELEASED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug, touchButtonInput_l)
    End Method
    

    Method releaseAndFired2(touchButtonInput_l:TouchButtonInput)
        Self.appendTouchButtonInput(Self.RELEASED_AND_FIRED_2_CurrentlyPressedTouchButtonSingletonDebug, touchButtonInput_l)
    End Method
    

    Method releaseAndFiredAssociated(touchButtonInput_l:TouchButtonInput)
        Self.appendTouchButtonInput(Self.ASSOCIATED_RELEASED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug, touchButtonInput_l)
    End Method
    

    Method pressedAndFired(touchButtonInput_l:TouchButtonInput)
        Self.appendTouchButtonInput(Self.PRESSED_AND_FIRED_CurrentlyPressedTouchButtonSingletonDebug, touchButtonInput_l)
    End Method
    

    Method pressedAndNotFired(touchButtonInput_l:TouchButtonInput)
        Self.appendTouchButtonInput(Self.PRESSED_AND_NOT_FIRED_CurrentlyPressedTouchButtonSingletonDebug, touchButtonInput_l)
    End Method
    

    Method removeAt:TouchButtonInput(index:Int)
        Local touchButtonInput_l:TouchButtonInput = TouchButtonInput(Super.removeAt(index))
        Self.listString_CurrentlyPressedTouchButtonSingletonDebug = Self.list_t.toString()
        Self.string__CurrentlyPressedTouchButtonSingletonDebug_t = New StringMaker.jinit_StringMaker().append(Self.listString_CurrentlyPressedTouchButtonSingletonDebug).append(Self.appendText_CurrentlyPressedTouchButtonSingletonDebug).toString()
        Return touchButtonInput_l
    End Method
    

    Method remove:Int(touchButtonInput_l:TouchButtonInput)
        Local isRemoved:Int = Super.remove(touchButtonInput_l)
        Self.listString_CurrentlyPressedTouchButtonSingletonDebug = Self.list_t.toString()
        Self.string__CurrentlyPressedTouchButtonSingletonDebug_t = New StringMaker.jinit_StringMaker().append(Self.listString_CurrentlyPressedTouchButtonSingletonDebug).append(Self.appendText_CurrentlyPressedTouchButtonSingletonDebug).toString()
        Return isRemoved
    End Method
    

    Method add(touchButtonInput_l:TouchButtonInput)
        Super.add(touchButtonInput_l)
        Self.listString_CurrentlyPressedTouchButtonSingletonDebug = Self.list_t.toString()
        Self.string__CurrentlyPressedTouchButtonSingletonDebug_t = New StringMaker.jinit_StringMaker().append(Self.listString_CurrentlyPressedTouchButtonSingletonDebug).append(Self.appendText_CurrentlyPressedTouchButtonSingletonDebug).toString()
    End Method
    

    Method toString:String()
        Return Self.string__CurrentlyPressedTouchButtonSingletonDebug_t
    End Method
End Type

Type CurrentlyPressedTouchButtonSingletonDebug_S
    Global jinst:CurrentlyPressedTouchButtonSingletonDebug_S
    Field instanceC:CurrentlyPressedTouchButtonSingletonDebug

    Function jc:CurrentlyPressedTouchButtonSingletonDebug_S()
        If jinst = Null Then
            jinst = New CurrentlyPressedTouchButtonSingletonDebug_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New CurrentlyPressedTouchButtonSingletonDebug.jinit_CurrentlyPressedTouchButtonSingletonDebug()
    End Method
    

    Function getInstance:CurrentlyPressedTouchButtonSingleton()
        Return CurrentlyPressedTouchButtonSingletonDebug_S.jc().instanceC
    End Function
End Type

