' Generated Code Do Not Modify
' package org.allbinary.view
' juses MidletCompositeInterface EmulatorViewInterface DemoGameMidletEventListener GameInitializedListenerInterface

Interface AllBinaryMidletViewInterface Extends MidletCompositeInterface, EmulatorViewInterface, DemoGameMidletEventListener, GameInitializedListenerInterface
    Method onResume()
    Method onPause()
    Method onDestroy()
End Interface

Type AllBinaryMidletViewInterface_S
    Global jinst:AllBinaryMidletViewInterface_S

    Function jc:AllBinaryMidletViewInterface_S()
        If jinst = Null Then
            jinst = New AllBinaryMidletViewInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

