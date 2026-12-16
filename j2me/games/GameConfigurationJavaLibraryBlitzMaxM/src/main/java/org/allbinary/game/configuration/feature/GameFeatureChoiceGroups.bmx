' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses StdUtil ABHashtable BasicArrayList

Type GameFeatureChoiceGroups Extends JObject
    Field hashtable_GameFeatureChoiceGroups_t:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameFeatureChoiceGroups()
        Self.hashtable_GameFeatureChoiceGroups_t = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Method jinit_GameFeatureChoiceGroups:GameFeatureChoiceGroups()
        Self.jfields_GameFeatureChoiceGroups()
        Return Self
    End Method
    

    Method get:ABHashtable()
        Return Self.hashtable_GameFeatureChoiceGroups_t
    End Method
    

    Method add(name:String, list:BasicArrayList)
        Self.hashtable_GameFeatureChoiceGroups_t.put(name, list)
    End Method
End Type

Type GameFeatureChoiceGroups_S
    Global jinst:GameFeatureChoiceGroups_S
    Field gameFeatureChoiceGroupsExclusive:GameFeatureChoiceGroups
    Field gameFeatureChoiceGroupsMultiple:GameFeatureChoiceGroups

    Function jc:GameFeatureChoiceGroups_S()
        If jinst = Null Then
            jinst = New GameFeatureChoiceGroups_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameFeatureChoiceGroupsExclusive = New GameFeatureChoiceGroups.jinit_GameFeatureChoiceGroups()
        Self.gameFeatureChoiceGroupsMultiple = New GameFeatureChoiceGroups.jinit_GameFeatureChoiceGroups()
    End Method
    

    Function getExclusiveInstance:GameFeatureChoiceGroups()
        Return GameFeatureChoiceGroups_S.jc().gameFeatureChoiceGroupsExclusive
    End Function
    

    Function getMultipleInstance:GameFeatureChoiceGroups()
        Return GameFeatureChoiceGroups_S.jc().gameFeatureChoiceGroupsMultiple
    End Function
End Type

