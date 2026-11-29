' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses GameFeatureControlledInterface BasicArrayList Exception RelativeRelationship

Interface ResourceRelativeRelationshipFactoryInterface Extends GameFeatureControlledInterface
    Method getResourceRelativeRelationshipList:BasicArrayList(resource:String)
    Method addResourceRelativeRelationship(resource:String, relativeRelationship_l:RelativeRelationship)
End Interface

Type ResourceRelativeRelationshipFactoryInterface_S
    Global jinst:ResourceRelativeRelationshipFactoryInterface_S

    Function jc:ResourceRelativeRelationshipFactoryInterface_S()
        If jinst = Null Then
            jinst = New ResourceRelativeRelationshipFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

