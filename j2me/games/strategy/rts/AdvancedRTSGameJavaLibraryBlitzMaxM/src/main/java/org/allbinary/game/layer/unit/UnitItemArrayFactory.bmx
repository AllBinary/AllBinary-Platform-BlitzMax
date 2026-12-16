' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses ItemArraySingletonFactoryInterface CommonSeps BasicColorFactory BasicColor CustomItemUtil ABCustomItem BasicGameResources FlagGameResources LayerInterfaceFactoryInterface Exception GameFeatureImageCacheFactory ImageCache Image LayerInterfaceFactoryImageItem ImageItem Animation RTSLayerTextAnimation RTSGameStrings

Type UnitItemArrayFactory Extends JObject Implements ItemArraySingletonFactoryInterface
    Field commonSeps_UnitItemArrayFactory_t:CommonSeps
    Field basicColor_UnitItemArrayFactory_t:BasicColor
    Field resources_UnitItemArrayFactory:BasicGameResources[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UnitItemArrayFactory()
        Self.commonSeps_UnitItemArrayFactory_t = CommonSeps_S.getInstance()
        Self.basicColor_UnitItemArrayFactory_t = BasicColorFactory_S.getInstance().WHITE
    End Method
    

    Method jinit_UnitItemArrayFactory:UnitItemArrayFactory(resources:BasicGameResources[])
        Self.jfields_UnitItemArrayFactory()
        Self.resources_UnitItemArrayFactory = resources
        Return Self
    End Method
    

    Method createFlagItem:ABCustomItem(flagResources:FlagGameResources, layerInterfaceFactoryInterface_l:LayerInterfaceFactoryInterface)
        Local name:String = flagResources.NAME
        Local index:Int = JR.indexOf(name, Self.commonSeps_UnitItemArrayFactory_t.SPACE)
        If index >= 0 Then
            name = (name)[index..]
        End If
        Return Self.createNamedFlagItem(flagResources, name, layerInterfaceFactoryInterface_l)
    End Method
    

    Method createNamedFlagItem:ABCustomItem(flagResources:FlagGameResources, name:String, layerInterfaceFactoryInterface_l:LayerInterfaceFactoryInterface)
        Local IMAGE_CACHE_l:ImageCache = ImageCache(GameFeatureImageCacheFactory_S.getInstance())
        Local image_l:Image = IMAGE_CACHE_l.getWithKey(flagResources.RESOURCE_ICON)
        Local item:ABCustomItem = New LayerInterfaceFactoryImageItem.jinit_LayerInterfaceFactoryImageItem(name, image_l, ImageItem_S.jc().LAYOUT_DEFAULT, flagResources.NAME, Self.basicColor_UnitItemArrayFactory_t, [Animation(New RTSLayerTextAnimation.jinit_RTSLayerTextAnimation(RTSGameStrings_S.getInstance().DRAGGABLE, image_l))], layerInterfaceFactoryInterface_l)
        Return item
    End Method
    

    Method getItems:ABCustomItem[]()
        Return UnitItemArrayFactory_S.jc().ITEMS
    End Method
    

    Method getResources:BasicGameResources[]()
        Return Self.resources_UnitItemArrayFactory
    End Method
    

    Method indexOf:Int(basicGameResources_l:BasicGameResources)
        If 1 Then
            Local index:Int = Self.resources_UnitItemArrayFactory.Length - 1
            #jl1
            While index >= 0
            If Self.resources_UnitItemArrayFactory[index] = basicGameResources_l Then
                Return index
            End If
                index :- 1
            Wend
        End If
        Return -1
    End Method
End Type

Type UnitItemArrayFactory_S
    Global jinst:UnitItemArrayFactory_S
    Field ITEMS:ABCustomItem[]

    Function jc:UnitItemArrayFactory_S()
        If jinst = Null Then
            jinst = New UnitItemArrayFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ITEMS = CustomItemUtil_S.getInstance().CUSTOM_ITEM_ARRAY
    End Method
End Type

