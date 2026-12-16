' Generated Code Do Not Modify
' package org.allbinary.animation.resource
' juses FeatureResourceAnimationInterfaceFactoryInterface LogUtil CommonStrings ABHashtable StringMaker Exception ImageCache BasicAnimationInterfaceFactoryInterface NullAnimationFactory RectangleFactory Rectangle ResourceLoadingLevelFactory CommonSeps

Type BaseResourceAnimationInterfaceFactoryInterfaceFactory Extends JObject Implements FeatureResourceAnimationInterfaceFactoryInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field hashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory_t:ABHashtable
    Field rectangleHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory:ABHashtable
    Field rectangleArrayOfArraysHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory:ABHashtable
    Field name_BaseResourceAnimationInterfaceFactoryInterfaceFactory:String
    Field initialized_BaseResourceAnimationInterfaceFactoryInterfaceFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseResourceAnimationInterfaceFactoryInterfaceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory:BaseResourceAnimationInterfaceFactoryInterfaceFactory(name:String, hashtable:ABHashtable, rectangleHashtable:ABHashtable, rectangleArrayHashtable:ABHashtable)
        Self.jfields_BaseResourceAnimationInterfaceFactoryInterfaceFactory()
        Self.hashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory_t = hashtable
        Self.rectangleHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory = rectangleHashtable
        Self.rectangleArrayOfArraysHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory = rectangleArrayHashtable
        Self.name_BaseResourceAnimationInterfaceFactoryInterfaceFactory = name
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_BaseResourceAnimationInterfaceFactoryInterfaceFactory
    End Method
    

    Method init(level:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Available List of Animations: ").append(Self.hashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory_t.toString()).toString(), Self, commonStrings_l.INIT)
        Self.setInitialized(True)
    End Method
    

    Method initImageCache(imageCache_l:ImageCache, level:Int)
    End Method
    

    Method add(resource:String, animationInterfaceFactoryInterface:BasicAnimationInterfaceFactoryInterface)
        If Self.hashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory_t.containsKey(resource) Then
            Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("Resource Already Created: ").append(resource).toString())
        End If
        Self.hashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory_t.put(resource, animationInterfaceFactoryInterface)
    End Method
    

    Method getBasicAnimationInterfaceFactoryInstance:BasicAnimationInterfaceFactoryInterface(resource:String)
        Local basicAnimationInterfaceFactoryInterfaceCanBeNull:Object = Self.hashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory_t.get(resource)
        If basicAnimationInterfaceFactoryInterfaceCanBeNull = Null Then
            Return NullAnimationFactory_S.jc().NULL_NOT_FOR_USE_ANIMATION_FACTORY
        End If
        Return BasicAnimationInterfaceFactoryInterface(basicAnimationInterfaceFactoryInterfaceCanBeNull)
    End Method
    

    Method getRectangle:Rectangle(resource:String)
        Local rectangleCanBeNull:Object = Self.rectangleHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory.get(resource)
        If rectangleCanBeNull = Null Then
            Return RectangleFactory_S.jc().SINGLETON
        End If
        Return Rectangle(rectangleCanBeNull)
    End Method
    

    Method addRectangle(resource:String, rectangle_l:Rectangle)
        Self.rectangleHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory.put(resource, rectangle_l)
    End Method
    

    Method getRectangleArrayOfArrays:Rectangle[][](resource:String)
        Local valueCanBeNull:Object = Self.rectangleArrayOfArraysHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory.get(resource)
        If valueCanBeNull <> Null Then
            Local rectangleArrayOfArrays:Rectangle[][] = jcast_BaseResourceAnimationInterfaceFactoryInterfaceFactory_N72869(valueCanBeNull)
            Return rectangleArrayOfArrays
        Else
            Return RectangleFactory_S.jc().ARRAY_OF_ARRAYS
        End If
        Return Null
    End Method
    

    Method addRectangleArrayOfArrays(resource:String, rectangleArrayOfArrays:Rectangle[][])
        Self.rectangleArrayOfArraysHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory.put(resource, rectangleArrayOfArrays)
    End Method
    

    Method isFeature:Int()
        Return False
    End Method
    

    Method isLoadingLevel:Int(level:Int)
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        If level = resourceLoadingLevelFactory_l.LOAD_ALL.getLevel() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(JR.className(Self)).append(CommonSeps_S.getInstance().SEMICOLON).append(CommonSeps_S.getInstance().SPACE).append(Self.name_BaseResourceAnimationInterfaceFactoryInterfaceFactory).toString()
    End Method
    

    Method getHashtable:ABHashtable()
        Return Self.hashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory_t
    End Method
    

    Method getRectangleHashtable:ABHashtable()
        Return Self.rectangleHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory
    End Method
    

    Method getRectangleArrayOfArraysHashtable:ABHashtable()
        Return Self.rectangleArrayOfArraysHashtable_BaseResourceAnimationInterfaceFactoryInterfaceFactory
    End Method
    

    Method setInitialized(initialized:Int)
        Self.initialized_BaseResourceAnimationInterfaceFactoryInterfaceFactory = initialized
    End Method
    

    Method isInitialized:Int()
        Return Self.initialized_BaseResourceAnimationInterfaceFactoryInterfaceFactory
    End Method
End Type

Type BaseResourceAnimationInterfaceFactoryInterfaceFactory_S
    Global jinst:BaseResourceAnimationInterfaceFactoryInterfaceFactory_S

    Function jc:BaseResourceAnimationInterfaceFactoryInterfaceFactory_S()
        If jinst = Null Then
            jinst = New BaseResourceAnimationInterfaceFactoryInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Extern "C"
    Function jcast_BaseResourceAnimationInterfaceFactoryInterfaceFactory_N72869:Rectangle[][](o:Object) = "allbinary_jcast_array"
End Extern

