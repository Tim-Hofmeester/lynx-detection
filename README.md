# Lynx detection
Repository for the data and code used in the publication: Tim R. Hofmeester, Neri H. Thorsen, Henrik Andrén, Joris P. G. M. Cromsigt, Jonas Kindberg, John D. C. Linnell, John Odden. Camera-trap-derived occupancy probability reflects species distribution rather than habitat use of a large carnivore. Ecosphere.

<b>Abstract</b>

Large carnivores are management-intensive species, making it essential to understand their distribution and population size. Camera traps are a popular tool for monitoring wildlife. Camera-trap data are often analyzed using occupancy models, as these explicitly model the detection process. The occupancy-abundance relationship suggests that the average occupancy in a study area can be used as a proxy for abundance, especially at low densities. However, there is much debate over how the estimated occupancy probability at a camera trap site should be interpreted, and if it represents animal movement rates, habitat selection, population distribution, or a combination of these. In this study, we compared three years of camera-trap data of Eurasian lynx (<i>Lynx lynx</i>) from a structured and extensive camera-trap grid in two study regions in Norway with two, largely independent, data sources from the same regions: 1) a long-term dataset of GPS-collar tracking data of lynx, and 2) management-motivated monitoring data of annual observations of lynx reproductive events (family groups). Comparing these three data sources (camera traps, GPS collar data, and lynx family group observations), we tested whether camera-trap-derived occupancy probabilities reflected habitat use, distribution, or both. We found that detection probability on camera traps reflected lynx habitat selection (habitats used when moving) as detection probabilities tended to be higher on hiking trails and forestry roads, and in places with a high terrain ruggedness index, as expected based on habitat selection and movement studies from GPS-collared lynx in the study areas. Detection probabilities tended to be higher in winter compared to summer. After correcting for detection probability, occupancy probability increased with snow-tracked observations of lynx family groups, but not the potential probability of use of the camera site inferred from GPS-collar data. These relationships were similar in both study regions, despite their differences in habitat configuration and topography. Our results suggest that the estimated occupancy probability from occupancy models can be used as a measure of distribution, and thus a proxy for density of large carnivores when applied in populations occurring at low densities (i.e., non-saturated) studied with a structured, but low-density, camera-trapping grid.
 

<b>Data</b>  
All files have four versions, one for each of the region and season combinations (r2 = region 2, r4 = region 4, w = winter, s = summer).

The <i>rsf.data</i> files contain the presence and pseudo-absence points for individual lynx locations with their covariates used in the resource selection probability function analysis.
| Column name | Data type   | Description                                 |
|-------------|-------------|---------------------------------------------|
| IDNR        | categorical | Individual identification number per lynx   |
| elev.s      | numerical   | Elevation (standardized value)  |
| tri.s      | numerical   | Terrein ruggedness index (standardized value)  |
| forest.s      | numerical   | Distance to the nearest forest (standardized value)  |
| field.s      | numerical   | Distance to the nearest agricultural field (standardized value)  |
| house.s      | numerical   | Distance to the nearest house (standardized value)  |
| pubroad.s      | numerical   | Distance to the nearest public road (standardized value)  |
| forroad.s      | numerical   | Distance to the nearest forest road (standardized value)  |
| presence      | numerical   | presence (1) or pseudo-absence (0)  |

<br>
The <i>ct.loc.covs</i> files contain the covariate data for all the camera trap locations.  

| Column name | Data type   | Description                                 |
|-------------|-------------|---------------------------------------------|
| LOKID        | categorical | Individual identification number per camera location   |
| elev.s      | numerical   | Elevation (standardized value)  |
| tri.s      | numerical   | Terrein ruggedness index (standardized value)  |
| forest.s      | numerical   | Distance to the nearest forest (standardized value)  |
| field.s      | numerical   | Distance to the nearest agricultural field (standardized value)  |
| house.s      | numerical   | Distance to the nearest house (standardized value)  |
| pubroad.s      | numerical   | Distance to the nearest public road (standardized value)  |
| forroad.s      | numerical   | Distance to the nearest forest road (standardized value)  |
| d.lynx.obs      | numerical   | Distance to the nearest observation of a lynx family group  |
| d.lynx.obs.s      | numerical   | Distance to the nearest observation of a lynx family group (standardized value)  |
| micro        | categorical | Description of the microsite of the camera placement   |
| logit.use        | numerical | Logit of the predicted use probability at the camera location, based on the RSPF  |
| ln.use        | numerical | Natural logarithm of the predicted use probability at the camera location, based on the RSPF  |
| ln.use.s        | numerical | Natural logarithm of the predicted use probability at the camera location, based on the RSPF (standardized value) |
| logit.use.s        | numerical | Logit of the predicted use probability at the camera location, based on the RSPF (standardized value) |
| year        | categorical | Year when the camera location was active   |

The <i>detec.hist</i> files contain the lynx detection histories as a matrix with camera locations as rows, and different months during the season as columns (presence 1 and absence 0). 

The Resource-Selection-Probability-Functions R script contains the code to run the rspfs on the provided data using the ResourceSelection package. The Occupancy-modelling R script contains the code to run the occupancy models on the provided data using the unmarked and ubms packages.

<b>Repository</b>

A version of this repository is archived using Zenodo:  
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24592114.svg)](https://doi.org/10.5281/zenodo.24592114)
