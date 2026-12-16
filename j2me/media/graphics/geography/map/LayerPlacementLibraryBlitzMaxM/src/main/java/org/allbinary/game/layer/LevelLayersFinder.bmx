' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses EnumerationUtil SmallIntegerSingletonFactory BasicArrayListD BasicArrayList Enumeration ABHashtable JInteger ABLayer

Type LevelLayersFinder Extends JObject
    Field enumerationUtil_LevelLayersFinder_t:EnumerationUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LevelLayersFinder()
        Self.enumerationUtil_LevelLayersFinder_t = EnumerationUtil_S.getInstance()
    End Method

    Method jinit_LevelLayersFinder:LevelLayersFinder()
        Self.jfields_LevelLayersFinder()
        Return Self
    End Method
    

    Method get:BasicArrayList(hashtable:ABHashtable)
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local enumeration_l:Enumeration = hashtable.keys()
        Local layerHashtableCanBeNull:ABHashtable
        Local integerCanBeNull:JInteger
        Local cachedIntegerCanBeNull:JInteger
        #jl1
        While Self.enumerationUtil_LevelLayersFinder_t.hasMoreElements(enumeration_l)
            layerHashtableCanBeNull = ABHashtable(hashtable.get(Self.enumerationUtil_LevelLayersFinder_t.nextElement(enumeration_l)))
            integerCanBeNull = JInteger(layerHashtableCanBeNull.get(ABLayer_S.jc().ID))
            cachedIntegerCanBeNull = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(integerCanBeNull.intValue()))
            If (Not list.contains(cachedIntegerCanBeNull)) Then
                list.add(cachedIntegerCanBeNull)
            End If
        Wend
        Return list
    End Method
End Type

Type LevelLayersFinder_S
    Global jinst:LevelLayersFinder_S
    Field instance:LevelLayersFinder

    Function jc:LevelLayersFinder_S()
        If jinst = Null Then
            jinst = New LevelLayersFinder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LevelLayersFinder.jinit_LevelLayersFinder()
    End Method
    

    Function getInstance:LevelLayersFinder()
        Return LevelLayersFinder_S.jc().instance
    End Function
End Type

