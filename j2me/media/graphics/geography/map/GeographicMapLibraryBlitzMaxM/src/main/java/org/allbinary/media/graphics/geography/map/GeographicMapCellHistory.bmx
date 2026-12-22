' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses UpdateMyFontInterface LogUtil BooleanFactory BasicArrayList TextAnimation AnimationBehavior Animation UpdateMyFontProcessor MyFontProcessor BasicArrayListD Font Graphics GeographicMapCellPosition JBoolean Exception BasicDecimal AllBinaryTiledLayer GPoint BasicColorFactory CommonStrings BasicGeographicMap

Type GeographicMapCellHistory Extends JObject Implements UpdateMyFontInterface
    Field logUtil_t:LogUtil
    Field booleanFactory_GeographicMapCellHistory_t:BooleanFactory
    Field list_GeographicMapCellHistory_t:BasicArrayList
    Field visitedList_GeographicMapCellHistory:BasicArrayList
    Field MISSED_INFO_GeographicMapCellHistory:String
    Field animation_GeographicMapCellHistory_t:Animation
    Field myFontProcessor_GeographicMapCellHistory_t:MyFontProcessor
    Field totalVisited_GeographicMapCellHistory:Int
    Field halfWidth_GeographicMapCellHistory:Int
    Field fontHeight_GeographicMapCellHistory:Int
    Field RED_GeographicMapCellHistory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellHistory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.booleanFactory_GeographicMapCellHistory_t = BooleanFactory_S.getInstance()
        Self.MISSED_INFO_GeographicMapCellHistory = "Missed"
        Self.animation_GeographicMapCellHistory_t = New TextAnimation.jinit_TextAnimation(Self.MISSED_INFO_GeographicMapCellHistory, AnimationBehavior_S.getInstance())
        Self.myFontProcessor_GeographicMapCellHistory_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.halfWidth_GeographicMapCellHistory = 0
        Self.fontHeight_GeographicMapCellHistory = 0
        Self.RED_GeographicMapCellHistory = BasicColorFactory_S.getInstance().RED.intValue()
    End Method
    

    Method jinit_GeographicMapCellHistory:GeographicMapCellHistory()
        Self.jfields_GeographicMapCellHistory()
        Self.list_GeographicMapCellHistory_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.visitedList_GeographicMapCellHistory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.init()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_GeographicMapCellHistory = font_l.getHeight()
        Self.myFontProcessor_GeographicMapCellHistory_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method getTotalVisited:Int()
        Return Self.totalVisited_GeographicMapCellHistory
    End Method
    

    Method getTotalNotVisited:Int()
        Return (Self.getSize() - Self.totalVisited_GeographicMapCellHistory)
    End Method
    

    Method getSize:Int()
        Return Self.list_GeographicMapCellHistory_t.size()
    End Method
    

    Method trackAll(list:BasicArrayList)
        Local size:Int = list.size()
        Self.list_GeographicMapCellHistory_t.ensureCapacity(size)
        Self.visitedList_GeographicMapCellHistory.ensureCapacity(size)
        Local geographicMapCellPosition_l:GeographicMapCellPosition
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            geographicMapCellPosition_l = GeographicMapCellPosition(list.get(index))
            Self.track(geographicMapCellPosition_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method track(geographicMapCellPosition_l:GeographicMapCellPosition)
        If (Not Self.list_GeographicMapCellHistory_t.contains(geographicMapCellPosition_l)) Then
            Self.list_GeographicMapCellHistory_t.add(geographicMapCellPosition_l)
            Self.visitedList_GeographicMapCellHistory.add(Self.booleanFactory_GeographicMapCellHistory_t.FALSE_)
        End If
    End Method
    

    Method getTracked:BasicArrayList()
        Return Self.list_GeographicMapCellHistory_t
    End Method
    

    Method getVisited:BasicArrayList()
        Return Self.visitedList_GeographicMapCellHistory
    End Method
    

    Method getAfterIfNotLast:GeographicMapCellPosition(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local localList:BasicArrayList = Self.list_GeographicMapCellHistory_t
        Local index:Int = localList.indexOf(geographicMapCellPosition_l)
        If localList.size() > (index + 1) Then
            Return GeographicMapCellPosition(localList.get(index + 1))
        End If
        Return geographicMapCellPosition_l
    End Method
    

    Method getFirstUnvisited:GeographicMapCellPosition()
        Local localList:BasicArrayList = Self.list_GeographicMapCellHistory_t
        Local localVisitedList:BasicArrayList = Self.visitedList_GeographicMapCellHistory
        Local size:Int = localVisitedList.size()
        Local value:JBoolean
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            value = JBoolean(Self.visitedList_GeographicMapCellHistory.get(index))
            If value = Self.booleanFactory_GeographicMapCellHistory_t.FALSE_ Then
                Return GeographicMapCellPosition(localList.get(index))
            End If
                index :+ 1
            Wend
        End If
        Return GeographicMapCellPosition(localList.get(0))
    End Method
    

    Method getFirstUnvisitedIndex:Int()
        Local localVisitedList:BasicArrayList = Self.visitedList_GeographicMapCellHistory
        Local size:Int = localVisitedList.size()
        Local value:JBoolean
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            value = JBoolean(Self.visitedList_GeographicMapCellHistory.get(index))
            If value = Self.booleanFactory_GeographicMapCellHistory_t.FALSE_ Then
                Return index
            End If
                index :+ 1
            Wend
        End If
        Return 0
    End Method
    

    Method getInPathButNotTracked:BasicArrayList(pathList:BasicArrayList)
        Local inPathButNotTrackedList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local localList:BasicArrayList = Self.list_GeographicMapCellHistory_t
        Local size:Int = pathList.size()
        Local geographicMapCellPosition_l:GeographicMapCellPosition
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            geographicMapCellPosition_l = GeographicMapCellPosition(pathList.get(index))
            If (Not localList.contains(geographicMapCellPosition_l)) Then
                inPathButNotTrackedList.add(geographicMapCellPosition_l)
            End If
                index :+ 1
            Wend
        End If
        Return inPathButNotTrackedList
    End Method
    

    Method isVisited:Int(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local index:Int = Self.list_GeographicMapCellHistory_t.indexOf(geographicMapCellPosition_l)
        If index <> -1 Then
            Local value:JBoolean = JBoolean(Self.visitedList_GeographicMapCellHistory.get(index))
            If value = Self.booleanFactory_GeographicMapCellHistory_t.TRUE_ Then
                Return True
            End If
        Else
        End If
        Return False
    End Method
    

    Method visit:Int(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local index:Int = Self.list_GeographicMapCellHistory_t.indexOf(geographicMapCellPosition_l)
        Local value:JBoolean
        If index <> -1 Then
            value = JBoolean(Self.visitedList_GeographicMapCellHistory.get(index))
            Local TRUE_:JBoolean = Self.booleanFactory_GeographicMapCellHistory_t.TRUE_
            If value <> TRUE_ Then
                Self.visitedList_GeographicMapCellHistory.set(index, TRUE_)
                Self.totalVisited_GeographicMapCellHistory :+ 1
                Return True
            End If
        Else
        End If
        Return False
    End Method
    

    Method isAllVisited:Int()
        If Self.totalVisited_GeographicMapCellHistory = (Self.getSize() - 1) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isAllVisited2:Int()
        If Self.totalVisited_GeographicMapCellHistory = Self.getSize() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isPortionVisited:Int(basicDecimal_l:BasicDecimal)
        Local size:Int = Self.getSize()
        Local numberRequired:Int = (size Shl basicDecimal_l.getScaledFactor()) / JR.nzI(Int(basicDecimal_l.getUnscaled()))
        Local numberNotVisited:Int = (Self.getSize() - 1) - Self.totalVisited_GeographicMapCellHistory
        If (size - numberNotVisited) > numberRequired Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method reset()
        Local localVisitedList:BasicArrayList = Self.visitedList_GeographicMapCellHistory
        Local localFalseBoolean:JBoolean = Self.booleanFactory_GeographicMapCellHistory_t.FALSE_
        Local size:Int = localVisitedList.size()
        If 1 Then
            Local index:Int = size - 1
            #jl5
            While index >= 0
            localVisitedList.set(index, localFalseBoolean)
                index :- 1
            Wend
        End If
        Self.totalVisited_GeographicMapCellHistory = 0
    End Method
    

    Method paintNotVisitedRelativeToPoint(graphics_l:Graphics, tiledLayer:AllBinaryTiledLayer, point:GPoint)
        Local x:Int = point.getX() - tiledLayer.getXP()
        Local y:Int = point.getY() - tiledLayer.getYP()
        If Self.halfWidth_GeographicMapCellHistory = 0 Then
            Self.halfWidth_GeographicMapCellHistory = (graphics_l.getFont().stringWidth(Self.MISSED_INFO_GeographicMapCellHistory) Sar 1)
        End If
        Local height:Int = 2 * Self.fontHeight_GeographicMapCellHistory
        Self.animation_GeographicMapCellHistory_t.paintXY(graphics_l, x + Self.halfWidth_GeographicMapCellHistory, y + (height))
    End Method
    

    Method paintNotVisited(graphics_l:Graphics, geographicMapInterface:BasicGeographicMap)
        Try
            Self.myFontProcessor_GeographicMapCellHistory_t.process(graphics_l)
            graphics_l.setColor(Self.RED_GeographicMapCellHistory)
            Local localVisitedList:BasicArrayList = Self.visitedList_GeographicMapCellHistory
            Local size:Int = localVisitedList.size()
            Local geographicMapCellPosition_l:GeographicMapCellPosition
            Local isCellVisitedBoolean:JBoolean
            If 1 Then
                Local index:Int = size
                #jl6
                While JR.preAddI(index, -1) >= 0
                geographicMapCellPosition_l = GeographicMapCellPosition(Self.list_GeographicMapCellHistory_t.get(index))
                isCellVisitedBoolean = JBoolean(localVisitedList.get(index))
                If (Not isCellVisitedBoolean.booleanValue()) Then
                    Local jhaN78541:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer(); Self.paintNotVisitedRelativeToPoint(graphics_l, jhaN78541, geographicMapCellPosition_l.getPoint())
                End If
                Wend
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "paintNotVisited", e)
        End Try
    End Method
    

    Method init()
        Self.list_GeographicMapCellHistory_t.clear()
        Self.visitedList_GeographicMapCellHistory.clear()
        Self.totalVisited_GeographicMapCellHistory = 0
    End Method
End Type

Type GeographicMapCellHistory_S
    Global jinst:GeographicMapCellHistory_S
    Field NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY:GeographicMapCellHistory[]

    Function jc:GeographicMapCellHistory_S()
        If jinst = Null Then
            jinst = New GeographicMapCellHistory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = New GeographicMapCellHistory[0]
    End Method
End Type

