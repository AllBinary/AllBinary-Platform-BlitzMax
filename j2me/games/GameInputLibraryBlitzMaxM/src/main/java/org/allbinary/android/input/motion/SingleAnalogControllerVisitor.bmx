' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses AnalogControllerVisitor AnalogLocationInputFactory AnalogLocationInput AllBinaryLayerManager AnalogLocationInputProcessor

Type SingleAnalogControllerVisitor Extends AnalogControllerVisitor
    Field playerInputId_SingleAnalogControllerVisitor:Int
    

    Method jinit_SingleAnalogControllerVisitor:SingleAnalogControllerVisitor(playerInputId:Int)
        Self.jinit_AnalogControllerVisitor()
        Self.playerInputId_SingleAnalogControllerVisitor = playerInputId
        Return Self
    End Method
    

    Method process(allbinaryLayerManager_l:AllBinaryLayerManager, analogLocationInputProcessor_l:AnalogLocationInputProcessor)
        Local analogLocationInput_l:AnalogLocationInput = AnalogLocationInputFactory_S.getInstance().getInstanceForPlayer(Self.playerInputId_SingleAnalogControllerVisitor)
        analogLocationInputProcessor_l.process(allbinaryLayerManager_l, analogLocationInput_l)
    End Method
End Type

Type SingleAnalogControllerVisitor_S
    Global jinst:SingleAnalogControllerVisitor_S

    Function jc:SingleAnalogControllerVisitor_S()
        If jinst = Null Then
            jinst = New SingleAnalogControllerVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

