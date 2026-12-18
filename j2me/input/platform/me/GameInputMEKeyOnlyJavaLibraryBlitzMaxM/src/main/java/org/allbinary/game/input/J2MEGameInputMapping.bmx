' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PersistentInputMapping GamePersistanceStrings J2MEKeyFactory AbeClientInformationInterface Exception GameKeyFactory Input

Type J2MEGameInputMapping Extends PersistentInputMapping
    

    Method jinit_J2MEGameInputMapping:J2MEGameInputMapping()
        Self.jinit_PersistentInputMapping(GamePersistanceStrings_S.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID)
        Return Self
    End Method
    

    Method init(abeClientInformation:AbeClientInformationInterface)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.INIT)
        J2MEKeyFactory_S.getInstance().init()
        Super.init(abeClientInformation)
        If (Self.getTotalMapped() = 0) Or Self.isDefaultNew() Then
            Self.getInputMapping().addMapping(Self.getDefault())
            Self.save(abeClientInformation)
        End If
    End Method
    

    Method isDelete:Int(input_l:Input)
        If Object(input_l) = Object(GameKeyFactory_S.getInstance().GAME_D) Then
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

Type J2MEGameInputMapping_S
    Global jinst:J2MEGameInputMapping_S

    Function jc:J2MEGameInputMapping_S()
        If jinst = Null Then
            jinst = New J2MEGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

