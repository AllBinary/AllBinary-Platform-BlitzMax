' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses NullUtil LogUtil CommonStrings SmallIntegerSingletonFactory Input StringMaker

Type InputFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_InputFactory_t:CommonStrings
    Field KEY_CODE_LABEL:String
    Field DEVICE_ID_LABEL:String
    Field MAX:Int
    Field inputIntegerArray:Input[]
    Field NO_INPUT:Input

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_InputFactory_t = CommonStrings_S.getInstance()
        Self.KEY_CODE_LABEL = "KeyCode: "
        Self.DEVICE_ID_LABEL = "DeviceId: "
        Self.MAX = SmallIntegerSingletonFactory_S.getInstance().getMin()
        Self.inputIntegerArray = New Input[Self.MAX]
        Self.NO_INPUT = New Input.jinit_Input(0, Self.commonStrings_InputFactory_t.UNKNOWN)
    End Method
    

    Method jinit_InputFactory:InputFactory()
        Self.jfields_InputFactory()
        Local size:Int = Self.inputIntegerArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.inputIntegerArray[index] = Self.NO_INPUT
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method add(id:Int, input_l:Input)
        Self.inputIntegerArray[id] = input_l
    End Method
    

    Method getInstanceById:Input(id:Int)
        If id < 0 Then
            id = -id
        End If
        If id > Self.inputIntegerArray.Length Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Warning id: ").appendint(id).toString(), Self, Self.commonStrings_InputFactory_t.GET_INSTANCE)
            Return Self.NO_INPUT
        End If
        Return Self.inputIntegerArray[id]
    End Method
End Type

Type InputFactory_S
    Global jinst:InputFactory_S
    Field instance:Object

    Function jc:InputFactory_S()
        If jinst = Null Then
            jinst = New InputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:InputFactory()
        If InputFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            InputFactory_S.jc().instance = New InputFactory.jinit_InputFactory()
        End If
        Return InputFactory(InputFactory_S.jc().instance)
    End Function
End Type

