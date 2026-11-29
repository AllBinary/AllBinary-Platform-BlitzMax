' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses AllBinaryLayerManager AnalogLocationInputProcessor

Type AnalogControllerVisitor Extends JObject

    Method jinit_AnalogControllerVisitor:AnalogControllerVisitor()
        Return Self
    End Method
    

    Method process(allbinaryLayerManager_l:AllBinaryLayerManager, analogLocationInputProcessor_l:AnalogLocationInputProcessor)
    End Method
End Type

Type AnalogControllerVisitor_S
    Global jinst:AnalogControllerVisitor_S

    Function jc:AnalogControllerVisitor_S()
        If jinst = Null Then
            jinst = New AnalogControllerVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

