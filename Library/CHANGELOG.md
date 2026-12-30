# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

# Changed

## [Unreleased]

## [1.0.2] - 2026-12-30
- Fixed the error "No charting libraries found" after upgrading from 1.0.0 to 1.0.1, caused by the browser combining the new renderer with a cached, older ChartBase.js. The renderers now import ChartBase.js with the library version in the URL.
- Fixed charts staying in memory after their cChart control was removed, for example when a dashboard rebuilds its widgets.
- Added the documentation to the package, as Help/ChartsDocumentation.md.
- Added the Web UI package as a dependency, so its scripts are included before the chart scripts in Index.html.

## [1.0.1] - 2026-08-17
- Added the piXAxisLabelMinRotation and piXAxisLabelMaxRotation properties to cChart to configure the rotation of the x-axis labels.
- Added the pbShowXAxis and pbShowYAxis properties to cChart to hide the x-axis or y-axis.
- Added the peHoverBehavior property to cChart to hover only the nearest point (hbNearest) or all points at the same x-axis index (hbIndex). The default is hbIndex.
- Added the peTooltipLocation property to cChart to position the tooltip near the hovered point (tlNearest) or at the average position of the hovered points (tlAverage). The default is tlNearest.
- Added the nTension member to tChartData to configure the curvature of lines.
- Added members to tChartData to configure the radius, border width and (hover) colors of all points in a series.
- Added members to tPointData to configure the (hover) background and border color of individual points.
- Added support for doughnut charts to the HighCharts renderer.
- Changed the JavaScript function registerRenderer to take the name of the charting library as its first parameter. Custom renderers need to be updated: registerRenderer("MyLibrary", MyRenderer, isSvg).
- Fixed Chart.js scatter and bubble charts breaking when changing a data point with a y value of 0.
- Fixed the chart data getting out of sync between the control and the renderer after removing a dataset.
- Fixed ChangeDataPoint not reporting an error when the index is out of bounds.
- Fixed the check for pie and doughnut charts in the Syncfusion renderer.

## [1.0.0] - 2026-06-08

- Initial version as a package.
