' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses NullUtil J2MEGameKey J2MEKeyFactory Input

Type PlatformKeyFactory Extends JObject

    Method jinit_PlatformKeyFactory:PlatformKeyFactory()
        Return Self
    End Method
    

    Method getString:String(keyCode:Int)
        Return J2MEGameKey_S.getString(keyCode)
    End Method
    

    Method isSubmission:Int(input_l:Input)
        Return J2MEKeyFactory_S.getInstance().isSubmission(input_l)
    End Method
    

    Method isDelete:Int(input_l:Input)
        Return J2MEKeyFactory_S.getInstance().isDelete(input_l)
    End Method
    

    Method isBackSpace:Int(input_l:Input)
        Return J2MEKeyFactory_S.getInstance().isBackSpace(input_l)
    End Method
    

    Method isLeft:Int(input_l:Input)
        Return J2MEKeyFactory_S.getInstance().isLeft(input_l)
    End Method
    

    Method isRight:Int(input_l:Input)
        Return J2MEKeyFactory_S.getInstance().isRight(input_l)
    End Method
    

    Method isUp:Int(input_l:Input)
        Return J2MEKeyFactory_S.getInstance().isUp(input_l)
    End Method
    

    Method isDown:Int(input_l:Input)
        Return J2MEKeyFactory_S.getInstance().isDown(input_l)
    End Method
    

    Method isEnter:Int(input_l:Input)
        Return J2MEKeyFactory_S.getInstance().isEnter(input_l)
    End Method
End Type

Type PlatformKeyFactory_S
    Global jinst:PlatformKeyFactory_S
    Field instance:Object

    Function jc:PlatformKeyFactory_S()
        If jinst = Null Then
            jinst = New PlatformKeyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:PlatformKeyFactory()
        If PlatformKeyFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            PlatformKeyFactory_S.jc().instance = New PlatformKeyFactory.jinit_PlatformKeyFactory()
        End If
        Return PlatformKeyFactory(PlatformKeyFactory_S.jc().instance)
    End Function
End Type

