' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses FeaturedResourceFactory BasicArrayListUtil BasicArrayList ResourceRelativeRelationshipFactoryInterface Exception StringMaker AllBinaryLayer PointFactory BasicArrayListD RelativeRelationship RelativeLayerRelationship

Type FeaturedResourceRelativeRelationshipFactory Extends FeaturedResourceFactory
    Field basicArrayListUtil_FeaturedResourceRelativeRelationshipFactory_t:BasicArrayListUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FeaturedResourceRelativeRelationshipFactory()
        Self.basicArrayListUtil_FeaturedResourceRelativeRelationshipFactory_t = BasicArrayListUtil_S.getInstance()
    End Method
    

    Method jinit_FeaturedResourceRelativeRelationshipFactory:FeaturedResourceRelativeRelationshipFactory()
        Self.jinit_FeaturedResourceFactory()
        Self.jfields_FeaturedResourceRelativeRelationshipFactory()
        Return Self
    End Method
    

    Method getRelativeRelationshipList:BasicArrayList(resource:String, layer:AllBinaryLayer)
        Local featureReleaseList:BasicArrayList = Self.getList()
        Local size:Int = Self.getList().size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local featureInterface:ResourceRelativeRelationshipFactoryInterface = ResourceRelativeRelationshipFactoryInterface(featureReleaseList.objectArray[index])
            If featureInterface.isFeature() Then
                Local list:BasicArrayList = featureInterface.getResourceRelativeRelationshipList(resource)
                If list <> Self.basicArrayListUtil_FeaturedResourceRelativeRelationshipFactory_t.getImmutableInstance() Then
                    Return Self.duplicate(list, layer)
                End If
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("Not available for current feature selection or Resource: ").append(resource).toString())
    End Method
    

    Method duplicate:BasicArrayList(list:BasicArrayList, layer:AllBinaryLayer)
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local newList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local relativeRelationship_l:RelativeRelationship = RelativeRelationship(list.objectArray[index])
            Local jhaN70642:Int = relativeRelationship_l.getX(); Local jhaN70625:GPoint = pointFactory_l.createXY(jhaN70642, relativeRelationship_l.getY()); newList.add(New RelativeLayerRelationship.jinit_RelativeLayerRelationship(layer, jhaN70625, BasicArrayListUtil_S.getInstance().getImmutableInstance()))
                index :+ 1
            Wend
        End If
        Return newList
    End Method
End Type

Type FeaturedResourceRelativeRelationshipFactory_S
    Global jinst:FeaturedResourceRelativeRelationshipFactory_S
    Field INSTANCE:FeaturedResourceRelativeRelationshipFactory

    Function jc:FeaturedResourceRelativeRelationshipFactory_S()
        If jinst = Null Then
            jinst = New FeaturedResourceRelativeRelationshipFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INSTANCE = New FeaturedResourceRelativeRelationshipFactory.jinit_FeaturedResourceRelativeRelationshipFactory()
    End Method
    

    Function getInstance:FeaturedResourceRelativeRelationshipFactory()
        Return FeaturedResourceRelativeRelationshipFactory_S.jc().INSTANCE
    End Function
End Type

