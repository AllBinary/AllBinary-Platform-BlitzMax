' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BasicArrayListD BasicArrayList TouchButtonInput

Type CurrentlyPressedTouchButtonSingleton Extends JObject
    Field list_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CurrentlyPressedTouchButtonSingleton()
        Self.list_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_CurrentlyPressedTouchButtonSingleton:CurrentlyPressedTouchButtonSingleton()
        Self.jfields_CurrentlyPressedTouchButtonSingleton()
        Return Self
    End Method
    

    Method size:Int()
        Return Self.list_t.size()
    End Method
    

    Method removeAt:TouchButtonInput(index:Int)
        Return TouchButtonInput(Self.list_t.removeAt(index))
    End Method
    

    Method remove:Int(touchButtonInput_l:TouchButtonInput)
        Return Self.list_t.remove(touchButtonInput_l)
    End Method
    

    Method get:TouchButtonInput(index:Int)
        Return TouchButtonInput(Self.list_t.objectArray[index])
    End Method
    

    Method contains:Int(touchButtonInput_l:TouchButtonInput)
        Return Self.list_t.contains(touchButtonInput_l)
    End Method
    

    Method add(touchButtonInput_l:TouchButtonInput)
        Self.list_t.add(touchButtonInput_l)
    End Method
End Type

Type CurrentlyPressedTouchButtonSingleton_S
    Global jinst:CurrentlyPressedTouchButtonSingleton_S
    Field instance:CurrentlyPressedTouchButtonSingleton

    Function jc:CurrentlyPressedTouchButtonSingleton_S()
        If jinst = Null Then
            jinst = New CurrentlyPressedTouchButtonSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CurrentlyPressedTouchButtonSingleton.jinit_CurrentlyPressedTouchButtonSingleton()
    End Method
    

    Function getInstance:CurrentlyPressedTouchButtonSingleton()
        Return CurrentlyPressedTouchButtonSingleton_S.jc().instance
    End Function
End Type

