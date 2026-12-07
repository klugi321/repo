-- Dimension date générée (T-SQL sans GENERATE_SERIES)
-- Plage définie par les variables dimdate_debut et dimdate_fin
with chiffres as (

    select n from (values (0), (1), (2), (3), (4), (5), (6), (7), (8), (9)) as v(n)

),

sequence as (

    select
        a.n + 10 * b.n + 100 * c.n + 1000 * d.n as i

    from chiffres as a

    cross join chiffres as b

    cross join chiffres as c

    cross join chiffres as d

),

jours as (

    select
        cast(dateadd(day, i, cast('{{ var("dimdate_debut") }}' as date)) as date) as date_jour

    from sequence

    where i <= datediff(day, cast('{{ var("dimdate_debut") }}' as date), cast('{{ var("dimdate_fin") }}' as date))

),

final as (

    select
        year(date_jour) * 10000 + month(date_jour) * 100 + day(date_jour) as date_key,
        date_jour as date_complete,
        year(date_jour) as annee,
        month(date_jour) as mois,

        case month(date_jour)
            when 1 then 'Janvier'
            when 2 then 'Février'
            when 3 then 'Mars'
            when 4 then 'Avril'
            when 5 then 'Mai'
            when 6 then 'Juin'
            when 7 then 'Juillet'
            when 8 then 'Août'
            when 9 then 'Septembre'
            when 10 then 'Octobre'
            when 11 then 'Novembre'
            else 'Décembre'
        end as nom_mois,

        datepart(quarter, date_jour) as trimestre,
        day(date_jour) as jour,

        -- 1 = lundi (indépendant de DATEFIRST ; 1900-01-01 était un lundi)
        datediff(day, '19000101', date_jour) % 7 + 1 as jour_semaine,

        case datediff(day, '19000101', date_jour) % 7
            when 0 then 'Lundi'
            when 1 then 'Mardi'
            when 2 then 'Mercredi'
            when 3 then 'Jeudi'
            when 4 then 'Vendredi'
            when 5 then 'Samedi'
            else 'Dimanche'
        end as nom_jour

    from jours

)

select * from final
