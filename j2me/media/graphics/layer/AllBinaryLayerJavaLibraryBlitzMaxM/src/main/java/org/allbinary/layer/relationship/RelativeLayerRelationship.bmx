' Generated Code Do Not Modify
' package org.allbinary.layer.relationship
' juses RelativeRelationship AllBinaryLayer GPoint BasicArrayList

Type RelativeLayerRelationship Extends RelativeRelationship
    Field layer_RelativeLayerRelationship:AllBinaryLayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RelativeLayerRelationship()
        Self.layer_RelativeLayerRelationship = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
    End Method
    

    Method jinit_RelativeLayerRelationship:RelativeLayerRelationship(layer:AllBinaryLayer, point:GPoint, typesAllowedList:BasicArrayList)
        Self.jinit_RelativeRelationship(point, typesAllowedList)
        Self.jfields_RelativeLayerRelationship()
        Self.layer_RelativeLayerRelationship = layer
        Return Self
    End Method
    

    Method getX:Int()
        Return (Self.layer_RelativeLayerRelationship.getXP() + Super.getX())
    End Method
    

    Method getY:Int()
        Return (Self.layer_RelativeLayerRelationship.getYP() + Super.getY())
    End Method
    

    Method getZ:Int()
        Return (Self.layer_RelativeLayerRelationship.getZP() + Super.getZ())
    End Method
End Type

Type RelativeLayerRelationship_S
    Global jinst:RelativeLayerRelationship_S

    Function jc:RelativeLayerRelationship_S()
        If jinst = Null Then
            jinst = New RelativeLayerRelationship_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

