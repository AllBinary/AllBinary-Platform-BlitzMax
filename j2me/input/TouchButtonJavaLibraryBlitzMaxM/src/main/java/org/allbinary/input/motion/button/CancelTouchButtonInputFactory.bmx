' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses NullUtil TouchButtonInput InputFactory BasicTouchInputFactory

Type CancelTouchButtonInputFactory Extends JObject
    Field cancelInputArray_CancelTouchButtonInputFactory:TouchButtonInput[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CancelTouchButtonInputFactory()
        Self.cancelInputArray_CancelTouchButtonInputFactory = New TouchButtonInput[InputFactory_S.getInstance().MAX]
    End Method
    

    Method jinit_CancelTouchButtonInputFactory:CancelTouchButtonInputFactory()
        Self.jfields_CancelTouchButtonInputFactory()
        Local basicTouchInputFactory_l:BasicTouchInputFactory = BasicTouchInputFactory_S.getInstance()
        If 1 Then
            Local index:Int = Self.cancelInputArray_CancelTouchButtonInputFactory.Length - 1
            #jl1
            While index >= 0
            Self.cancelInputArray_CancelTouchButtonInputFactory[index] = basicTouchInputFactory_l.NONE
                index :- 1
            Wend
        End If
        JR.asetO(Self.cancelInputArray_CancelTouchButtonInputFactory, basicTouchInputFactory_l.UP.getSourceId(), basicTouchInputFactory_l.DOWN)
        JR.asetO(Self.cancelInputArray_CancelTouchButtonInputFactory, basicTouchInputFactory_l.DOWN.getSourceId(), basicTouchInputFactory_l.UP)
        JR.asetO(Self.cancelInputArray_CancelTouchButtonInputFactory, basicTouchInputFactory_l.LEFT.getSourceId(), basicTouchInputFactory_l.RIGHT)
        JR.asetO(Self.cancelInputArray_CancelTouchButtonInputFactory, basicTouchInputFactory_l.RIGHT.getSourceId(), basicTouchInputFactory_l.LEFT)
        Return Self
    End Method
    

    Method getCancel:TouchButtonInput(touchButtonInput_l:TouchButtonInput)
        Return TouchButtonInput(JR.agetO(Self.cancelInputArray_CancelTouchButtonInputFactory, touchButtonInput_l.getSourceId()))
    End Method
End Type

Type CancelTouchButtonInputFactory_S
    Global jinst:CancelTouchButtonInputFactory_S
    Field instance:Object

    Function jc:CancelTouchButtonInputFactory_S()
        If jinst = Null Then
            jinst = New CancelTouchButtonInputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:CancelTouchButtonInputFactory()
        If CancelTouchButtonInputFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            CancelTouchButtonInputFactory_S.jc().instance = New CancelTouchButtonInputFactory.jinit_CancelTouchButtonInputFactory()
        End If
        Return CancelTouchButtonInputFactory(CancelTouchButtonInputFactory_S.jc().instance)
    End Function
End Type

