' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses StdUtil ABHashtable JInteger BasicColor BasicColorFactory

Type BasicColorCacheFactory Extends JObject
    Field hashtable_BasicColorCacheFactory_t:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicColorCacheFactory()
        Self.hashtable_BasicColorCacheFactory_t = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Method jinit_BasicColorCacheFactory:BasicColorCacheFactory()
        Self.jfields_BasicColorCacheFactory()
        Return Self
    End Method
    

    Method add(basicDefaultColor:BasicColor)
        Self.hashtable_BasicColorCacheFactory_t.put(New JInteger.jinit_JInteger(basicDefaultColor.intValue()), basicDefaultColor)
    End Method
    

    Method getAndOrCreate:BasicColor(integer_l:JInteger)
        Local basicColor_l:BasicColor = BasicColor(Self.hashtable_BasicColorCacheFactory_t.get(integer_l))
        If basicColor_l = Null Then
            basicColor_l = BasicColorFactory_S.getInstance().createInstance(integer_l.intValue())
            Self.hashtable_BasicColorCacheFactory_t.put(integer_l, basicColor_l)
        End If
        Return basicColor_l
    End Method
End Type

Type BasicColorCacheFactory_S
    Global jinst:BasicColorCacheFactory_S
    Field instance:BasicColorCacheFactory

    Function jc:BasicColorCacheFactory_S()
        If jinst = Null Then
            jinst = New BasicColorCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicColorCacheFactory.jinit_BasicColorCacheFactory()
    End Method
    

    Function getInstance:BasicColorCacheFactory()
        Return BasicColorCacheFactory_S.jc().instance
    End Function
End Type

