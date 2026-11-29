' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Input InputFactory StringUtil

Type PCGameKey Extends Input
    

    Method jinit_PCGameKey:PCGameKey(keyCode:Int, name:String)
        Self.jinit_Input(keyCode, name)
        Local id:Int = Self.getId()
        If id >= 0 Then
            InputFactory_S.getInstance().add(id, Self)
        End If
        Return Self
    End Method
    

    Method toString:String()
        Return ("PCGameKey: " + Super.toString())
    End Method
End Type

Type PCGameKey_S
    Global jinst:PCGameKey_S

    Function jc:PCGameKey_S()
        If jinst = Null Then
            jinst = New PCGameKey_S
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

