' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses StdUtil ABHashtable BasicArrayList

Type InGameFeatureChoiceGroups Extends JObject
    Field hashtable_InGameFeatureChoiceGroups_t:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InGameFeatureChoiceGroups()
        Self.hashtable_InGameFeatureChoiceGroups_t = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Method jinit_InGameFeatureChoiceGroups:InGameFeatureChoiceGroups()
        Self.jfields_InGameFeatureChoiceGroups()
        Return Self
    End Method
    

    Method get:ABHashtable()
        Return Self.hashtable_InGameFeatureChoiceGroups_t
    End Method
    

    Method add(name:String, list:BasicArrayList)
        Self.hashtable_InGameFeatureChoiceGroups_t.put(name, list)
    End Method
End Type

Type InGameFeatureChoiceGroups_S
    Global jinst:InGameFeatureChoiceGroups_S
    Field gameFeatureChoiceGroupsExclusive:InGameFeatureChoiceGroups
    Field gameFeatureChoiceGroupsMultiple:InGameFeatureChoiceGroups

    Function jc:InGameFeatureChoiceGroups_S()
        If jinst = Null Then
            jinst = New InGameFeatureChoiceGroups_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameFeatureChoiceGroupsExclusive = New InGameFeatureChoiceGroups.jinit_InGameFeatureChoiceGroups()
        Self.gameFeatureChoiceGroupsMultiple = New InGameFeatureChoiceGroups.jinit_InGameFeatureChoiceGroups()
    End Method
    

    Function getExclusiveInstance:InGameFeatureChoiceGroups()
        Return InGameFeatureChoiceGroups_S.jc().gameFeatureChoiceGroupsExclusive
    End Function
    

    Function getMultipleInstance:InGameFeatureChoiceGroups()
        Return InGameFeatureChoiceGroups_S.jc().gameFeatureChoiceGroupsMultiple
    End Function
End Type

