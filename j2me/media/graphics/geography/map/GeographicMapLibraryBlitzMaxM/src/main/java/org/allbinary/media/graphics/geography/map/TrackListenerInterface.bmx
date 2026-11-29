' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses AllBinaryLayer

Interface TrackListenerInterface
    Method finished(layerInterface:AllBinaryLayer)
End Interface

Type TrackListenerInterface_S
    Global jinst:TrackListenerInterface_S

    Function jc:TrackListenerInterface_S()
        If jinst = Null Then
            jinst = New TrackListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

