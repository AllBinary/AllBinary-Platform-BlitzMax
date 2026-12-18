' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PersistentInputMapping GamePersistanceStrings PCKeyFactory TouchMotionGestureFactory TrackballMotionGestureFactory BasicTouchInputFactory AbeClientInformationInterface Exception Input

Type PCGameInputMapping Extends PersistentInputMapping
    

    Method jinit_PCGameInputMapping:PCGameInputMapping()
        Self.jinit_PersistentInputMapping(GamePersistanceStrings_S.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID)
        Return Self
    End Method
    

    Method init(abeClientInformation:AbeClientInformationInterface)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.INIT)
        PCKeyFactory_S.getInstance()
        TouchMotionGestureFactory_S.getInstance()
        TrackballMotionGestureFactory_S.getInstance()
        BasicTouchInputFactory_S.getInstance()
        Super.init(abeClientInformation)
        If (Self.getTotalMapped() = 0) Or Self.isDefaultNew() Then
            Self.getInputMapping().addMapping(Self.getDefault())
            Self.save(abeClientInformation)
        End If
    End Method
    

    Method isDelete:Int(input_l:Input)
        If Object(input_l) = Object(PCKeyFactory_S.getInstance().DEL) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isSystemInput:Int(input_l:Input)
        Return False
    End Method
End Type

Type PCGameInputMapping_S
    Global jinst:PCGameInputMapping_S

    Function jc:PCGameInputMapping_S()
        If jinst = Null Then
            jinst = New PCGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

