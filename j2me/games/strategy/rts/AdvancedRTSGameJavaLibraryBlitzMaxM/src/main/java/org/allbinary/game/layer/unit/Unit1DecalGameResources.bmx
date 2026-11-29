' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses BasicGameResources NullUtil Exception AndroidUtil GameGraphicsResourceUtil GraphicsFeatureFactory

Type Unit1DecalGameResources Extends BasicGameResources
    

    Method jinit_Unit1DecalGameResources:Unit1DecalGameResources()
        Self.jinit_BasicGameResources()
        Local ROOT:String = "/unit_decal"
        Local SMALL:String = "_20_by_20.png"
        Local MEDIUM:String = SMALL
        Local SIZE_FOUR:String = SMALL
        Local SIZE_FIVE:String = SMALL
        Local SIZE_SIX:String = SMALL
        Local SIZE:String[] = [String(SMALL), String(MEDIUM), String(SIZE_FOUR), String(SIZE_FIVE), String(SIZE_SIX)]
        Super.init(ROOT, SIZE)
        Return Self
    End Method
    

    Method append(ROOT:String, sizeString:String)
        Super.append(ROOT, sizeString)
    End Method
    

    Method getString:String()
        If AndroidUtil_S.isAndroid() Then
            Return GameGraphicsResourceUtil_S.getInstance().getStringForFeature(GraphicsFeatureFactory_S.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS)
        Else
            Return Super.getString()
        End If
        Return ""
    End Method
End Type

Type Unit1DecalGameResources_S
    Global jinst:Unit1DecalGameResources_S
    Field instance:Object

    Function jc:Unit1DecalGameResources_S()
        If jinst = Null Then
            jinst = New Unit1DecalGameResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:BasicGameResources()
        If Unit1DecalGameResources_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            Unit1DecalGameResources_S.jc().instance = New Unit1DecalGameResources.jinit_Unit1DecalGameResources()
        End If
        Return Unit1DecalGameResources(Unit1DecalGameResources_S.jc().instance)
    End Function
End Type

