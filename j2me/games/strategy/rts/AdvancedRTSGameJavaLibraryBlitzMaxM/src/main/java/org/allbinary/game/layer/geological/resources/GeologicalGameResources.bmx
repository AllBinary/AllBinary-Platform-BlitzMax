' Generated Code Do Not Modify
' package org.allbinary.game.layer.geological.resources
' juses BasicGameResources NullUtil Exception AndroidUtil GameGraphicsResourceUtil GraphicsFeatureFactory

Type GeologicalGameResources Extends BasicGameResources
    

    Method jinit_GeologicalGameResources:GeologicalGameResources()
        Self.jinit_BasicGameResources()
        Local ROOT:String = "/resource"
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

Type GeologicalGameResources_S
    Global jinst:GeologicalGameResources_S
    Field instance:Object

    Function jc:GeologicalGameResources_S()
        If jinst = Null Then
            jinst = New GeologicalGameResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:BasicGameResources()
        If GeologicalGameResources_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GeologicalGameResources_S.jc().instance = New GeologicalGameResources.jinit_GeologicalGameResources()
        End If
        Return GeologicalGameResources(GeologicalGameResources_S.jc().instance)
    End Function
End Type

