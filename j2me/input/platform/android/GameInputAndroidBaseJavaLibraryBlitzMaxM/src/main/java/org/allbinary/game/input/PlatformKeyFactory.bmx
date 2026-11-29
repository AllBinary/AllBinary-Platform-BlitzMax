' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses NullUtil ActivityFractureControllerUtilFactory AndroidKeyFactory AndroidGameKey Input

Type PlatformKeyFactory Extends JObject
    Field androidKeyFactory_PlatformKeyFactory_t:AndroidKeyFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlatformKeyFactory()
        Self.androidKeyFactory_PlatformKeyFactory_t = ActivityFractureControllerUtilFactory_S.getInstance()
    End Method

    Method jinit_PlatformKeyFactory:PlatformKeyFactory()
        Self.jfields_PlatformKeyFactory()
        Return Self
    End Method
    

    Method getString:String(keyCode:Int)
        Return AndroidGameKey_S.getString(keyCode)
    End Method
    

    Method isSubmission:Int(input_l:Input)
        Return Self.androidKeyFactory_PlatformKeyFactory_t.isSubmission(input_l)
    End Method
    

    Method isDelete:Int(input_l:Input)
        Return Self.androidKeyFactory_PlatformKeyFactory_t.isDelete(input_l)
    End Method
    

    Method isBackSpace:Int(input_l:Input)
        Return Self.androidKeyFactory_PlatformKeyFactory_t.isBackSpace(input_l)
    End Method
    

    Method isLeft:Int(input_l:Input)
        Return Self.androidKeyFactory_PlatformKeyFactory_t.isLeft(input_l)
    End Method
    

    Method isRight:Int(input_l:Input)
        Return Self.androidKeyFactory_PlatformKeyFactory_t.isRight(input_l)
    End Method
    

    Method isUp:Int(input_l:Input)
        Return Self.androidKeyFactory_PlatformKeyFactory_t.isUp(input_l)
    End Method
    

    Method isDown:Int(input_l:Input)
        Return Self.androidKeyFactory_PlatformKeyFactory_t.isDown(input_l)
    End Method
    

    Method isEnter:Int(input_l:Input)
        Return Self.androidKeyFactory_PlatformKeyFactory_t.isEnter(input_l)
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

