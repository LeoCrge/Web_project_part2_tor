
const topics= [
    {
        id:"1",
        title: "It was just an accident",
        desc: "Vahid, an Azerbaijani auto mechanic, was once imprisoned by Iranian authorities. During his sentence, he was interrogated blindfolded. One day, a man named Eghbal enters his workshop. His prosthetic leg creaks, and Vahid thinks he recognizes one of his former torturers.",
        img:"/assets/just_an_accident.png",
        infoUrl: "https://en.wikipedia.org/wiki/It_Was_Just_an_Accident",
        trailer: "https://www.youtube.com/watch?v=nF04v-ze2Yc" },
    {
        id:"2",
        title: "Bugonia",
        desc: "Two conspiracy obsessed young men kidnap the high-powered CEO of a major company, convinced that she is an alien intent on destroying planet Earth.",
        img:"/assets/bugonia.png",
        infoUrl: "https://en.wikipedia.org/wiki/Bugonia_(film)",
        trailer: "https://www.youtube.com/watch?v=bd_5HcTujfc" },
    {  
        id:"3",
        title:"One Battle After Another",
        desc: "When their evil nemesis resurfaces after 16 years, a band of ex-revolutionaries reunite to rescue the daughter of one of their own.",
        img:"/assets/one_battle.png",
        infoUrl: "https://en.wikipedia.org/wiki/One_Battle_After_Another",
        trailer: "https://www.youtube.com/watch?v=feOQFKv2Lw4"

        },
    {   
        id:"4",
        title:"Sinners",
        desc:"Trying to leave their troubled lives behind, twin brothers return to their hometown to start again, only to discover that an even greater evil is waiting to welcome them back.",
        img:"/assets/sinners.png",
        infoUrl: "https://en.wikipedia.org/wiki/Sinners_(2025_film)",
        trailer: "https://www.youtube.com/watch?v=bKGxHflevuk",

    }
    
];

if (typeof window !== 'undefined') {
    window.topics = topics;
}

module.exports = topics;
