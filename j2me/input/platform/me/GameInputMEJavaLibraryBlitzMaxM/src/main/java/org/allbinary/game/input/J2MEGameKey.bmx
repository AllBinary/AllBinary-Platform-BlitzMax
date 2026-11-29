' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Input InputFactory StringMaker StringUtil

Type J2MEGameKey Extends Input
    

    Method jinit_J2MEGameKey:J2MEGameKey(key:Int, keyName:String)
        Self.jinit_Input(key, keyName)
        Local id:Int = Self.getId()
        If id >= 0 Then
            Local inputFactory_l:InputFactory = InputFactory_S.getInstance()
            inputFactory_l.add(id, Self)
        End If
        Return Self
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append("J2MEGameKey: ").append(Super.toString()).toString()
    End Method
End Type

Type J2MEGameKey_S
    Global jinst:J2MEGameKey_S

    Function jc:J2MEGameKey_S()
        If jinst = Null Then
            jinst = New J2MEGameKey_S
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

