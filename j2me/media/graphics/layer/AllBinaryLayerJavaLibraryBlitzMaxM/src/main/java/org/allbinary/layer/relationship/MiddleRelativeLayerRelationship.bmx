' Generated Code Do Not Modify
' package org.allbinary.layer.relationship
' juses RelativeLayerRelationship PointFactory BasicArrayListUtil AllBinaryLayer Exception

Type MiddleRelativeLayerRelationship Extends RelativeLayerRelationship
    

    Method jinit_MiddleRelativeLayerRelationship:MiddleRelativeLayerRelationship(layer:AllBinaryLayer)
        Self.jinit_RelativeLayerRelationship(layer, PointFactory_S.getInstance().createXY(layer.getHalfWidth(), layer.getHalfHeight()), BasicArrayListUtil_S.getInstance().getImmutableInstance())
        Return Self
    End Method
End Type

Type MiddleRelativeLayerRelationship_S
    Global jinst:MiddleRelativeLayerRelationship_S

    Function jc:MiddleRelativeLayerRelationship_S()
        If jinst = Null Then
            jinst = New MiddleRelativeLayerRelationship_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

