' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses PointFactory BasicArrayListUtil BasicArrayList GPoint

Type RelativeRelationship Extends JObject
    Field typesAllowedList_RelativeRelationship:BasicArrayList
    Field x_RelativeRelationship:Int
    Field y_RelativeRelationship:Int
    Field z_RelativeRelationship:Int
    

    Method jinit_RelativeRelationship:RelativeRelationship(point:GPoint, typesAllowedList:BasicArrayList)
        Self.x_RelativeRelationship = point.getX()
        Self.y_RelativeRelationship = point.getY()
        Self.z_RelativeRelationship = point.getZ()
        Self.typesAllowedList_RelativeRelationship = typesAllowedList
        Return Self
    End Method
    

    Method getX:Int()
        Return Self.x_RelativeRelationship
    End Method
    

    Method getY:Int()
        Return Self.y_RelativeRelationship
    End Method
    

    Method getZ:Int()
        Return Self.z_RelativeRelationship
    End Method
    

    Method getTypesAllowedList:BasicArrayList()
        Return Self.typesAllowedList_RelativeRelationship
    End Method
    

    Method setTypesAllowedList(typesAllowedList:BasicArrayList)
        Self.typesAllowedList_RelativeRelationship = typesAllowedList
    End Method
End Type

Type RelativeRelationship_S
    Global jinst:RelativeRelationship_S
    Field NULL_RELATIVE_RELATIONSHIP:RelativeRelationship

    Function jc:RelativeRelationship_S()
        If jinst = Null Then
            jinst = New RelativeRelationship_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_RELATIVE_RELATIONSHIP = New RelativeRelationship.jinit_RelativeRelationship(PointFactory_S.getInstance().ZERO_ZERO, BasicArrayListUtil_S.getInstance().getImmutableInstance())
    End Method
End Type

