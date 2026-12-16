' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses BasicArrayListUtil StdUtil ABHashtable JInteger BasicArrayList Exception

Type PathCacheFactory Extends JObject
    Field basicArrayListUtil_PathCacheFactory_t:BasicArrayListUtil
    Field hashtable_PathCacheFactory_t:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathCacheFactory()
        Self.basicArrayListUtil_PathCacheFactory_t = BasicArrayListUtil_S.getInstance()
        Self.hashtable_PathCacheFactory_t = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Method jinit_PathCacheFactory:PathCacheFactory()
        Self.jfields_PathCacheFactory()
        Return Self
    End Method
    

    Method getSize:Int()
        Return Self.hashtable_PathCacheFactory_t.size()
    End Method
    

    Method add(pathId:JInteger, list:BasicArrayList)
        Self.hashtable_PathCacheFactory_t.put(pathId, list)
    End Method
    

    Method remove(pathId:JInteger)
        Self.hashtable_PathCacheFactory_t.remove(pathId)
    End Method
    

    Method removeAll()
        Self.hashtable_PathCacheFactory_t.clear()
        If Self.hashtable_PathCacheFactory_t.size() > 0 Then
            Throw New Exception.jinit_Exception("Did not clear")
        End If
    End Method
    

    Method getOrCreate:BasicArrayList(pathIdInteger:JInteger)
        Local listCanBeNull:Object = Self.hashtable_PathCacheFactory_t.get(pathIdInteger)
        If listCanBeNull = Null Then
            listCanBeNull = Self.basicArrayListUtil_PathCacheFactory_t.getImmutableInstance()
        End If
        Return BasicArrayList(listCanBeNull)
    End Method
End Type

Type PathCacheFactory_S
    Global jinst:PathCacheFactory_S
    Field pathFactory:PathCacheFactory

    Function jc:PathCacheFactory_S()
        If jinst = Null Then
            jinst = New PathCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.pathFactory = New PathCacheFactory.jinit_PathCacheFactory()
    End Method
    

    Function getInstance:PathCacheFactory()
        Return PathCacheFactory_S.jc().pathFactory
    End Function
End Type

