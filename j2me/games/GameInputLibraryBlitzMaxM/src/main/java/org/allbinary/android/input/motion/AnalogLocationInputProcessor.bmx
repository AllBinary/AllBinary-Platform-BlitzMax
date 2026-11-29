' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses AllBinaryLayerManager AnalogLocationInput

Type AnalogLocationInputProcessor Extends JObject

    Method jinit_AnalogLocationInputProcessor:AnalogLocationInputProcessor()
        Return Self
    End Method
    

    Method process(allbinaryLayerManager_l:AllBinaryLayerManager, analogLocationInput_l:AnalogLocationInput)
    End Method
End Type

Type AnalogLocationInputProcessor_S
    Global jinst:AnalogLocationInputProcessor_S

    Function jc:AnalogLocationInputProcessor_S()
        If jinst = Null Then
            jinst = New AnalogLocationInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

