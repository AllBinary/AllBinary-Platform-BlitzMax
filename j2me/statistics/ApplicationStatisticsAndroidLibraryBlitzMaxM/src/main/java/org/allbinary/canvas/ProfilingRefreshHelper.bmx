' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses AndroidGameStatistics JInteger View JSystem StringMaker

Type ProfilingRefreshHelper Extends AndroidGameStatistics
    Field firstTime_ProfilingRefreshHelper:Int
    Field bestFrameProcessingTime_ProfilingRefreshHelper:Int
    Field worstFrameProcessingTime_ProfilingRefreshHelper:Int
    Field frameProcessingTimeElapsed_ProfilingRefreshHelper:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ProfilingRefreshHelper()
        Self.firstTime_ProfilingRefreshHelper = True
    End Method
    

    Method jinit_ProfilingRefreshHelper:ProfilingRefreshHelper()
        Self.jinit_AndroidGameStatistics()
        Self.jfields_ProfilingRefreshHelper()
        Return Self
    End Method
    

    Method initView(view_l:View)
        Super.initView(view_l)
        Self.frameProcessingTimeElapsed_ProfilingRefreshHelper = Self.getTimeDelayHelper().getStartTime()
        Self.bestFrameProcessingTime_ProfilingRefreshHelper = JInteger_S.jc().MAX_VALUE
        Self.worstFrameProcessingTime_ProfilingRefreshHelper = 0
    End Method
    

    Method nextFrame()
        Self.frameProcessingTimeElapsed_ProfilingRefreshHelper = JSystem_S.currentTimeMillis() - Self.frameProcessingTimeElapsed_ProfilingRefreshHelper
        If Self.firstTime_ProfilingRefreshHelper <> True Then
            If Self.frameProcessingTimeElapsed_ProfilingRefreshHelper > Long(Self.worstFrameProcessingTime_ProfilingRefreshHelper) Then
                Self.worstFrameProcessingTime_ProfilingRefreshHelper = Int(Self.frameProcessingTimeElapsed_ProfilingRefreshHelper)
            End If
            If Self.frameProcessingTimeElapsed_ProfilingRefreshHelper < Long(Self.bestFrameProcessingTime_ProfilingRefreshHelper) Then
                Self.bestFrameProcessingTime_ProfilingRefreshHelper = Int(Self.frameProcessingTimeElapsed_ProfilingRefreshHelper)
            End If
        Else
            Self.firstTime_ProfilingRefreshHelper = False
        End If
        Super.nextFrame()
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(Super.toString()).append(" Worst: ").appendint(Self.worstFrameProcessingTime_ProfilingRefreshHelper).append(" Best: ").appendint(Self.bestFrameProcessingTime_ProfilingRefreshHelper).toString()
    End Method
End Type

Type ProfilingRefreshHelper_S
    Global jinst:ProfilingRefreshHelper_S
    Field instance:ProfilingRefreshHelper

    Function jc:ProfilingRefreshHelper_S()
        If jinst = Null Then
            jinst = New ProfilingRefreshHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ProfilingRefreshHelper.jinit_ProfilingRefreshHelper()
    End Method
    

    Function getInstance:AndroidGameStatistics()
        Return ProfilingRefreshHelper_S.jc().instance
    End Function
End Type

