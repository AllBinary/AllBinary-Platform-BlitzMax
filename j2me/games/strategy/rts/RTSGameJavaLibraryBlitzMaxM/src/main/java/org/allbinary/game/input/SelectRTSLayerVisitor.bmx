' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Visitor

Type SelectRTSLayerVisitor Extends Visitor
    

    Method jinit_SelectRTSLayerVisitor:SelectRTSLayerVisitor()
        Self.jinit_Visitor()
        Return Self
    End Method
End Type

Type SelectRTSLayerVisitor_S
    Global jinst:SelectRTSLayerVisitor_S

    Function jc:SelectRTSLayerVisitor_S()
        If jinst = Null Then
            jinst = New SelectRTSLayerVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

