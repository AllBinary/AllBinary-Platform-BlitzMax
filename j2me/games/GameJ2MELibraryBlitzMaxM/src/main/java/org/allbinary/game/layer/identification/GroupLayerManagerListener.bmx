' Generated Code Do Not Modify
' package org.allbinary.game.layer.identification
' juses LayerManagerEventListener LogUtil BasicArrayListD BasicArrayList LayerManagerEventHandler Group GroupInterfaceCompositeInterface StringMaker ForcedLogUtil EventStrings AllBinaryEventObject AllBinaryLayer LayerManagerEvent Exception CommonSeps CommonLabels

Type GroupLayerManagerListener Extends LayerManagerEventListener
    Field logUtil_t:LogUtil
    Field list_GroupLayerManagerListener_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GroupLayerManagerListener()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.list_GroupLayerManagerListener_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_GroupLayerManagerListener:GroupLayerManagerListener()
        Self.jinit_LayerManagerEventListener()
        Self.jfields_GroupLayerManagerListener()
        LayerManagerEventHandler_S.getInstance().addListener(Self)
        Return Self
    End Method
    

    Method clear()
        Local groupList:BasicArrayList
        Local size:Int = Self.list_GroupLayerManagerListener_t.size()
        If 1 Then
            Local index:Int = size - 1
            #jl1
            While index >= 0
            groupList = BasicArrayList(Self.list_GroupLayerManagerListener_t.objectArray[index])
            groupList.clear()
                index :- 1
            Wend
        End If
    End Method
    

    Method getGroupSizeFromInterface:Int(groupInterfaceCompositeInterface_l:GroupInterfaceCompositeInterface)
        Local groupInterfaceArray:Group[] = groupInterfaceCompositeInterface_l.getGroupInterface()
        Return Self.getGroupSize(groupInterfaceArray[0])
    End Method
    

    Method getGroupSize:Int(groupInterface:Group)
        Local id:Int = groupInterface.getGroupId()
        Return Self.getGroupSizeById(id)
    End Method
    

    Method getList:BasicArrayList(groupInterface:Group)
        Local id:Int = groupInterface.getGroupId()
        Return Self.getListById(id)
    End Method
    

    Method getListById:BasicArrayList(groupId:Int)
        Local groupList:BasicArrayList = BasicArrayList(Self.list_GroupLayerManagerListener_t.objectArray[groupId])
        Return groupList
    End Method
    

    Method getGroupSizeById:Int(groupId:Int)
        Local groupList:BasicArrayList = BasicArrayList(Self.list_GroupLayerManagerListener_t.objectArray[groupId])
        Local size:Int = groupList.size()
        Return size
    End Method
    

    Method areAllOtherGroupsEmpty:Int(groupInterface:Group)
        Local id:Int = groupInterface.getGroupId()
        Local size:Int = Self.list_GroupLayerManagerListener_t.size()
        If 1 Then
            Local index:Int = size - 1
            #jl2
            While index >= 0
            If id <> index Then
                Local groupSize:Int = Self.getGroupSizeById(index)
                If groupSize <> 0 Then
                    Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Group Size: ").appendint(groupSize).toString(), Self, "areAllOtherGroupsEmpty")
                    Return False
                End If
            End If
                index :- 1
            Wend
        End If
        Return True
    End Method
    

    Method isIdInList:Int(id:Int, excludeGroupList:BasicArrayList)
        Local size:Int = excludeGroupList.size()
        Local groupInterfaceArray:Group[]
        Local groupInterface:Group
        Local groupId:Int = 0
        If 1 Then
            Local index:Int = size - 1
            #jl3
            While index >= 0
            groupInterfaceArray = Group[](excludeGroupList.objectArray[index])
            Local size2:Int = groupInterfaceArray.Length
            If 1 Then
                Local index2:Int = 0
                #jl4
                While index2 < size2
                groupInterface = groupInterfaceArray[index2]
                groupId = groupInterface.getGroupId()
                If groupId = id Then
                    Return True
                End If
                    index2 :+ 1
                Wend
            End If
                index :- 1
            Wend
        End If
        Return False
    End Method
    

    Method areAllOtherGroupsLessThan:Int(excludeGroupList:BasicArrayList, maxSize:Int)
        Local size:Int = Self.list_GroupLayerManagerListener_t.size()
        If 1 Then
            Local index:Int = size - 1
            #jl5
            While index >= 0
            If (Not Self.isIdInList(index, excludeGroupList)) Then
                Local groupSize:Int = Self.getGroupSizeById(index)
                If groupSize >= maxSize Then
                    Return False
                End If
            End If
                index :- 1
            Wend
        End If
        Return True
    End Method
    

    Method init(total:Int)
        #jl6
        While Self.list_GroupLayerManagerListener_t.size() <= (total + 1)
            Self.list_GroupLayerManagerListener_t.add(New BasicArrayListD.jinit_BasicArrayListD())
        Wend
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onCreateLayerManagerEvent(layerManagerEvent_l:LayerManagerEvent)
        Local layerInterface:AllBinaryLayer = layerManagerEvent_l.getLayerInterface()
        Local groupInterfaceArray:Group[] = layerInterface.getGroupInterface()
        Local size:Int = groupInterfaceArray.Length
        Local id:Int = 0
        Local groupList:BasicArrayList
        If 1 Then
            Local index:Int = 0
            #jl7
            While index < size
            id = groupInterfaceArray[index].getGroupId()
            groupList = BasicArrayList(Self.list_GroupLayerManagerListener_t.objectArray[id])
            If groupList = Null Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("id: ").appendint(id).toString(), Self, "onCreateLayerManagerEvent")
            End If
            If (Not groupList.contains(layerInterface)) Then
                groupList.add(layerInterface)
            Else
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method onDeleteLayerManagerEvent(layerManagerEvent_l:LayerManagerEvent)
        Local layerInterface:AllBinaryLayer = layerManagerEvent_l.getLayerInterface()
        Local groupInterfaceArray:Group[] = layerInterface.getGroupInterface()
        Local size:Int = groupInterfaceArray.Length
        Local id:Int = 0
        Local groupList:BasicArrayList
        If 1 Then
            Local index:Int = 0
            #jl8
            While index < size
            id = groupInterfaceArray[index].getGroupId()
            groupList = BasicArrayList(Self.list_GroupLayerManagerListener_t.objectArray[id])
            groupList.remove(layerInterface)
                index :+ 1
            Wend
        End If
    End Method
    

    Method log()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local GROUP_l:String = "Group: "
        Local SPACE:String = CommonSeps_S.getInstance().SPACE
        Local TOTAL_LABEL:String = CommonLabels_S.getInstance().TOTAL_LABEL
        Local size:Int = Self.list_GroupLayerManagerListener_t.size()
        If 1 Then
            Local index:Int = size - 1
            #jl9
            While index >= 0
            Local groupList:BasicArrayList = BasicArrayList(Self.list_GroupLayerManagerListener_t.objectArray[index])
            stringBuffer.append(GROUP_l)
            stringBuffer.appendint(index)
            stringBuffer.append(SPACE)
            stringBuffer.append(TOTAL_LABEL)
            stringBuffer.appendint(groupList.size())
            stringBuffer.append(SPACE)
                index :- 1
            Wend
        End If
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "log")
    End Method
End Type

Type GroupLayerManagerListener_S
    Global jinst:GroupLayerManagerListener_S
    Field SINGLETON:GroupLayerManagerListener

    Function jc:GroupLayerManagerListener_S()
        If jinst = Null Then
            jinst = New GroupLayerManagerListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New GroupLayerManagerListener.jinit_GroupLayerManagerListener()
    End Method
    

    Function getInstance:GroupLayerManagerListener()
        Return GroupLayerManagerListener_S.jc().SINGLETON
    End Function
End Type

