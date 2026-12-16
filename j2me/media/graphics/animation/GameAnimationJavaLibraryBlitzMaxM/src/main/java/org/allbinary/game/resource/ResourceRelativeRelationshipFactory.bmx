' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses ResourceRelativeRelationshipFactoryInterface BasicArrayListUtil StdUtil ABHashtable Exception BasicArrayList BasicArrayListD RelativeRelationship

Type ResourceRelativeRelationshipFactory Extends JObject Implements ResourceRelativeRelationshipFactoryInterface
    Field basicArrayListUtil_ResourceRelativeRelationshipFactory_t:BasicArrayListUtil
    Field hashtable_ResourceRelativeRelationshipFactory_t:ABHashtable
    Field initialized_ResourceRelativeRelationshipFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ResourceRelativeRelationshipFactory()
        Self.basicArrayListUtil_ResourceRelativeRelationshipFactory_t = BasicArrayListUtil_S.getInstance()
        Self.hashtable_ResourceRelativeRelationshipFactory_t = StdUtil_S.getInstance().createHashtable()
    End Method

    Method jinit_ResourceRelativeRelationshipFactory:ResourceRelativeRelationshipFactory()
        Self.jfields_ResourceRelativeRelationshipFactory()
        Return Self
    End Method
    

    Method init(level:Int)
        Self.setInitialized(True)
    End Method
    

    Method getResourceRelativeRelationshipList:BasicArrayList(resource:String)
        Local listCanBeNull:Object = Self.hashtable_ResourceRelativeRelationshipFactory_t.get(resource)
        If listCanBeNull = Null Then
            Return Self.basicArrayListUtil_ResourceRelativeRelationshipFactory_t.getImmutableInstance()
        End If
        Return BasicArrayList(listCanBeNull)
    End Method
    

    Method addResourceRelativeRelationship(resource:String, hardPoint:RelativeRelationship)
        Local list:BasicArrayList = Self.getResourceRelativeRelationshipList(resource)
        If list = Self.basicArrayListUtil_ResourceRelativeRelationshipFactory_t.getImmutableInstance() Then
            list = New BasicArrayListD.jinit_BasicArrayListD()
        End If
        list.add(hardPoint)
        Self.hashtable_ResourceRelativeRelationshipFactory_t.put(resource, list)
    End Method
    

    Method isLoadingLevel:Int(level:Int)
        Return False
    End Method
    

    Method isFeature:Int()
        Return False
    End Method
    

    Method setInitialized(initialized:Int)
        Self.initialized_ResourceRelativeRelationshipFactory = initialized
    End Method
    

    Method isInitialized:Int()
        Return Self.initialized_ResourceRelativeRelationshipFactory
    End Method
End Type

Type ResourceRelativeRelationshipFactory_S
    Global jinst:ResourceRelativeRelationshipFactory_S

    Function jc:ResourceRelativeRelationshipFactory_S()
        If jinst = Null Then
            jinst = New ResourceRelativeRelationshipFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

