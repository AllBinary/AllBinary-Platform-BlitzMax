' Generated Code Do Not Modify
' package org.allbinary.game.input.analog
' juses BasicArrayListD BasicArrayList AnalogLocationInput

Type AnalogLocationInputFactory Extends JObject
    Field list_AnalogLocationInputFactory_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AnalogLocationInputFactory()
        Self.list_AnalogLocationInputFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_AnalogLocationInputFactory:AnalogLocationInputFactory()
        Self.jfields_AnalogLocationInputFactory()
        Return Self
    End Method
    

    Method addPlayer(playerInputId:Int)
        Local analogLocationInput_l:AnalogLocationInput = AnalogLocationInput_S.jc().NULL_ANALOG_LOCATION_INPUT
        If playerInputId < Self.list_AnalogLocationInputFactory_t.size() Then
            analogLocationInput_l = AnalogLocationInput(Self.list_AnalogLocationInputFactory_t.get(playerInputId))
        End If
        If analogLocationInput_l = AnalogLocationInput_S.jc().NULL_ANALOG_LOCATION_INPUT Then
            analogLocationInput_l = New AnalogLocationInput.jinit_AnalogLocationInput(playerInputId)
            Self.list_AnalogLocationInputFactory_t.add(analogLocationInput_l)
        End If
    End Method
    

    Method getInstanceForPlayer:AnalogLocationInput(playerInputId:Int)
        Return AnalogLocationInput(Self.list_AnalogLocationInputFactory_t.get(playerInputId))
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_AnalogLocationInputFactory_t
    End Method
End Type

Type AnalogLocationInputFactory_S
    Global jinst:AnalogLocationInputFactory_S
    Field instance:AnalogLocationInputFactory

    Function jc:AnalogLocationInputFactory_S()
        If jinst = Null Then
            jinst = New AnalogLocationInputFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnalogLocationInputFactory.jinit_AnalogLocationInputFactory()
    End Method
    

    Function getInstance:AnalogLocationInputFactory()
        Return AnalogLocationInputFactory_S.jc().instance
    End Function
End Type

