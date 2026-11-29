' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Input InputFactory StringUtil

Type AndroidGameKey Extends Input
    

    Method jinit_AndroidGameKey:AndroidGameKey(keyCode:Int, name:String)
        Self.jinit_Input(keyCode, name)
        Local inputFactory_l:InputFactory = InputFactory_S.getInstance()
        inputFactory_l.inputIntegerArray[Self.getId()] = Self
        Return Self
    End Method
    

    Method toString:String()
        Return ("AndroidGameKey: " + Super.toString())
    End Method
End Type

Type AndroidGameKey_S
    Global jinst:AndroidGameKey_S

    Function jc:AndroidGameKey_S()
        If jinst = Null Then
            jinst = New AndroidGameKey_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getString:String(keyCode:Int)
        Local input_l:Input = InputFactory_S.getInstance().getInstanceById(keyCode)
        If input_l <> Null Then
            Return input_l.getName()
        Else
            Return StringUtil_S.getInstance().EMPTY_STRING
        End If
        Return ""
    End Function
End Type

