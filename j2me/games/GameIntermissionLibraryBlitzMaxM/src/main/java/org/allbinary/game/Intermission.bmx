' Generated Code Do Not Modify
' package org.allbinary.game
' juses IntermissionInterface TimeDelayHelper NullIntermissionEnableListener IntermissionEnableListenerInterface

Type Intermission Extends JObject Implements IntermissionInterface
    Field enabled_Intermission:Int
    Field timeElapsedHelper_Intermission:TimeDelayHelper
    Field intermissionEnableListener_Intermission:IntermissionEnableListenerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Intermission()
        Self.timeElapsedHelper_Intermission = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.intermissionEnableListener_Intermission = NullIntermissionEnableListener_S.getInstance()
    End Method
    

    Method jinit_Intermission:Intermission()
        Self.jfields_Intermission()
        Return Self
    End Method
    

    Method setListener(enableListener:IntermissionEnableListenerInterface)
        Self.intermissionEnableListener_Intermission = enableListener
    End Method
    

    Method getTimeDelayHelper:TimeDelayHelper()
        Return Self.timeElapsedHelper_Intermission
    End Method
    

    Method setEnabled(enabled:Int)
        Self.enabled_Intermission = enabled
        If Self.isEnabled() Then
            Self.getTimeDelayHelper().setStartTimeTNT()
        End If
        Self.intermissionEnableListener_Intermission.notifyIntermission(enabled)
    End Method
    

    Method isEnabled:Int()
        Return Self.enabled_Intermission
    End Method
End Type

Type Intermission_S
    Global jinst:Intermission_S

    Function jc:Intermission_S()
        If jinst = Null Then
            jinst = New Intermission_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

